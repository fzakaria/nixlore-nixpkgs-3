From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: remove assertion if emby enabled: no emby module exists
Date: Tue, 07 May 2019 09:21:09 +0000
Message-ID: <61080.c490003860@nixpkgs.nixlore.dev>
In-Reply-To: <61080@nixpkgs.nixlore.dev>
References: <61080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61080#issuecomment-490003860
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm running the tests correctly, the jellyfin test didn't run before this commit:
```
nix-build --no-out-link '<nixpkgs/nixos/tests/jellyfin.nix>'                                                                                  
error: attribute 'emby' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/misc/jellyfin.nix:53:22
(use '--show-trace' to show detailed location information)```
Wheras now, it doesn't report explicit success, but it appears to run successfully.
