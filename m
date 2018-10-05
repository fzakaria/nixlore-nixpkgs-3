From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imperative containers broken on 18.03/nixos-unstable
Date: Fri, 05 Oct 2018 13:16:19 +0000
Message-ID: <40355.c427362443@nixpkgs.nixlore.dev>
In-Reply-To: <40355@nixpkgs.nixlore.dev>
References: <40355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-427362443
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after some digging, I have found out what is going wrong, and how we can fix it.
The fact that this worked before seems to have been pure coincidence.

Because we are user `root` within the container namespace, the `nix` commands assume single-user mode, and try to modify the store directly. However, the `root` inside the user namespace is different than the `root` that owns `/nix/store`. Hence we can't modify the store at al, and the `nix` command crashes.   Instead,  we should force `nixos-container` to talk to the host nix daemon instead:

The solution is to force the `root` user to use the host daemon, which we can do as follows:
```
$ sudo nixos-container root-login 
# export NIX_REMOTE=daemon
# nixos-rebuild switch
```
When we are not the `root` user in the container, nix commands already work as expected...
```
[arian@t430s:~]$ sudo nixos-container create test --config 'users.users.arian = { isNormalUser = true; createHome = true; };'

[arian@t430s:~]$ sudo nixos-container start test

[arian@t430s:~]$ sudo nixos-container root-login test
#  nix-channel --add  https://nixos.org/channels/nixos-18.03 nixpkgs
# nix-channel --update
# su arian
$ <all nix commands now work>
```
We should add the `NIX_REMOTE=daemon` environment variable to the `root-login` command, and then everything should work as expected...
