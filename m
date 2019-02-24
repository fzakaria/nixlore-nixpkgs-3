From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Sun, 24 Feb 2019 14:07:14 +0000
Message-ID: <55945.c466780299@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-466780299
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After downloading the latest `18.09` channel, the upgrade worked. I have now (on the previously failing machine):
```console
alexey@Alexey-MacBook-NixOS:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.24, NixOS, 18.09.2253.753f58d9a42 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2253.753f58d9a42"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
(Note that the line about "denied permission" is gone now.)

I suppose this can be closed for now, unless someone has any idea of how to debug original problem.
