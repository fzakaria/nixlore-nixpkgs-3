From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Sat, 22 Feb 2020 18:32:25 +0000
Message-ID: <80169.c589985101@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#issuecomment-589985101
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleanups (from commit message):
```
* machinectl terminate during container start was a hack, probably wrong one
* use "systemctl restart" consistently for declarative and imperative containers
* fix "nixos-container terminate" command. We have to notify systemd we want
  unit to be stopped, because otherwise it will be started back due to
  restart on failure policy.
* add a bit docs to stop/terminate/destroy, to clarify which one does what
* add missing "nixos-container restart" docs
```
@arianvp I was not able to remove `machinectl poweroff`, for some reason it doesn't poweroff machine, but just kills it.

Also, with this PR `machinectl terminate` behavior had changed. I think I'll add release notes, to clarify this bit. `nixos-container terminate/destroy` works though.
