From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Enable configuring permissions of home dir
Date: Thu, 09 Jan 2020 15:54:32 +0000
Message-ID: <76552.c572623762@nixpkgs.nixlore.dev>
In-Reply-To: <76552@nixpkgs.nixlore.dev>
References: <76552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76552#issuecomment-572623762
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW Speaking of improvements to this module, does anybody has a clear guess on how to fix this warnings I've been getting lately:

```
trace: warning: In file /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/torrent/transmission.nix
a list is being assigned to the option config.users.users.
This will soon be an error as type loaOf is deprecated.
See https://git.io/fj2zm for more information.
Do
  users.users =
    { transmission = {...}; ...}
instead of
  users.users =
    [ { name = "transmission"; ...} ...]

trace: warning: In file /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/torrent/transmission.nix
a list is being assigned to the option config.users.groups.
This will soon be an error as type loaOf is deprecated.
See https://git.io/fj2zm for more information.
Do
  users.groups =
    { transmission = {...}; ...}
instead of
  users.groups =
    [ { name = "transmission"; ...} ...]
```
