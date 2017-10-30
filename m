From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish prints error on startup
Date: Mon, 30 Oct 2017 13:14:26 +0000
Message-ID: <30645.c340439793@nixpkgs.nixlore.dev>
In-Reply-To: <30645@nixpkgs.nixlore.dev>
References: <30645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30645#issuecomment-340439793
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found some more Information; here is some context with high debug level:
```
<4> fish: io_buffer_t::read: blocking read on fd 3
<4> fish: Exec job 'set value (echo $variable | /nix/store/d8xpyjpammvl3839m4drsx1xk7m2d91q-gnused
-4.4/bin/sed 's/[^=]*=//')' with id 10
<3> fish: Skipping fork: no output for internal builtin 'set'
<3> fish: Set status of set value (echo $variable | /nix/store/d8xpyjpammvl3839m4drsx1xk7m2d91q-gn
used-4.4/bin/sed 's/[^=]*=//') to 0 using short circuit
<3> fish: Job is constructed
<4> fish: Continue job 10, gid -2 (set value (echo $variable | /nix/store/d8xpyjpammvl3839m4drsx1x
k7m2d91q-gnused-4.4/bin/sed 's/[^=]*=//')), COMPLETED, NON-INTERACTIVE
<5> fish: intern /nix/store/y7rdwg8vp8m9snbyy0mcixxbd3zpz1xj-fish-foreign-env-git-20170324/share/f
ish-foreign-env/functions/fenv.apply.fish
<4> fish: Exec job 'test "$key" = 'PATH'' with id 9
<3> fish: Skipping fork: no output for internal builtin 'test'
<3> fish: Set status of test "$key" = 'PATH' to 1 using short circuit
<3> fish: Job is constructed
<4> fish: Continue job 9, gid -2 (test "$key" = 'PATH'), COMPLETED, NON-INTERACTIVE
<4> fish: Exec job 'set -g -x $key $value' with id 11
<3> fish: Skipping fork: ordinary output for internal builtin 'set'
set: Tried to change the read-only variable “_”
<3> fish: Set status of set -g -x $key $value to 1 using short circuit
<3> fish: Job is constructed
<4> fish: Continue job 11, gid -2 (set -g -x $key $value), COMPLETED, NON-INTERACTIVE
<3> fish: Job is constructed
```
Looks like this is happening from the dynamical build environment for fish. This explains the special behavior of described in the original issue, my `startx` session runs inside of an fish session, so the environment is not build again.
