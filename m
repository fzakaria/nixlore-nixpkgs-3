From: "OctavianOG" <OctavianOG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: root SSH activation fails the switch (exit 4) when the user bus is not up
Date: Tue, 29 Dec 2026 16:10:28 +0000
Message-ID: <595780.c8191720499@nixpkgs.nixlore.dev>
In-Reply-To: <595780@nixpkgs.nixlore.dev>
References: <595780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595780#issuecomment-8191720499
X-GitHub-Login: OctavianOG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**switch-to-configuration-ng: let a system leave some users out of a switch, and bound the wait for the others**

The same exit 4 also happens without a root SSH activation, and there is a second problem: a hang.

`do_system_switch` runs a child as every logged-in user that has `/run/user/<uid>`, waits for it with `.wait()` (no time
limit), and sets `exit_code = 4` if it fails. That gives every logged-in user control over the result of a system switch:

- **The session ends during the switch.** The last logout (or `loginctl terminate-user`) stops the user manager while the
  child talks to it. The child exits with "Connection is closed", and the switch exits 4 although every system unit is fine.
  A deploy tool that rolls back on a failed switch then rolls back a healthy system.
- **A user unit fails.** A drop-in in `~/.config/systemd/user` for any NixOS user unit is enough.
- **The user bus does not answer.** If the process that owns `/run/user/<uid>/bus` accepts and never replies, the child never
  returns and the switch hangs for ever. A `nixos-activation.service` in `~/.config/systemd/user` that never ends should
  do the same, because the child waits for that unit without a limit (read in the source, not tested).
- **The runtime directory cannot be read.** With a user FUSE mount on `/run/user/<uid>`, `stat` fails for root with an error
  other than "not found", which also sets exit 4.
- **The user's session units fail late.** `user@<uid>.service` or a session scope that is in the failed state when the switch
  lists failed units gives exit 4 as well.

**Why this is also a security problem:** on a machine with untrusted or automated users, an unprivileged user can block every
system update, security updates included. With automatic rollback, that user can also undo one.

**Proposal**
1. An option such as `system.switch.skipUsers` (a list of uids or user names, default empty). The tool does not look at
   `/run/user/<uid>` for these users, does not start the child, and does not count failed units in `user-<uid>.slice`. It
   prints one line for each skipped user.
2. A time limit for the child of every other user, for example `system.switch.userTimeout`. After it, the tool stops the
   child and reports the user by name.
3. Separately: decide whether a failed user activation should give exit 4 at all, or a warning. The Perl implementation
   ignored that status.

I run a patch for point 1 (37 added lines plus a 10-line unit test), with a VM test for each case above that was tested, and can
open a pull request if this direction is acceptable.
