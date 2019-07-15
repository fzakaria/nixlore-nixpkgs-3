From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add user configuration homeMode option
Date: Mon, 15 Jul 2019 12:30:45 +0000
Message-ID: <59988.c511382446@nixpkgs.nixlore.dev>
In-Reply-To: <59988@nixpkgs.nixlore.dev>
References: <59988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59988#issuecomment-511382446
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review per https://nixos.org/nixpkgs/manual/#sec-reviewing-contributions and top comment in https://raw.githubusercontent.com/NixOS/nixpkgs/master/.github/PULL_REQUEST_TEMPLATE.md .

##### Reviewed points

- [x] changes are backward compatible
- [x] removed options are declared with `mkRemovedOptionModule`: *none*
- [x] changes that are not backward compatible are documented in release notes: *none*
- [x] module tests succeed on `x86_64-linux`: `mutable-users.nix`, `misc.nix`, *see comment below*
- [ ] options types are appropriate: *see suggestion below*
- [ ] options description is set: *see suggestion below*
- [ ] options example is provided: *see suggestion below*
- [ ] documentation affected by the changes is updated: *see comment below*

##### Possible improvements

* *There is a possible race condition in the code*: According to https://perldoc.perl.org/File/Path.html , the default mode is `0777` minus `umask`.  With the pull request at hand, the home directory is hence first created with liberal access bits, then chmod'ed into an access mode that is likely more restrictive.  When using `nixos-rebuild switch`, a local attacker might use the time window between `mkdir` and `chmod` to enter the newly created home directory.  I'm not sure if there is a way to exploit this opportunity to cause any real harm.  Yet, to be on the safe side, I suggest to re-add the mode argument (with `oct($u->{homeMode})`) to the `make_path` command, while retaining the `chmod` call from this pull request's current version.
* Are only octal numbers allowed for the mode?  This should be stated in the option's description.  Maybe bad input could be caught with `types.strMatching`, like `0[0-7]{3}`?
* Maybe set an example for the `homeMode` option, e.g. `"0750"`?

##### Comments

* `users-groups.nix` has no maintainers set.  To raise some attention, I'm notifying those who touched similar code in the module recently (per `git log` and `git blame`): @zimbatm @edolstra @aszlig
* NixOS documentation might be updated to make this option visible to readers, but I don't consider this option to be that vital to warrant such an update.
* There is no explicit test for user account management, but `mutable-users.nix` and `misc.nix` seem to probe some aspects of the users-groups mechanism. Both succeed.
* I tried all combinations of the following with this pull request, with success:
  * Add new users with various home dir mode.
  * Change home dir modes of existing users.
  * Apply changes with `mutableUsers=true`.
  * Apply changes with `mutableUsers=false`.
* All tests described here were performed after rebasing the pull request onto current `nixos-unstable` channel.
