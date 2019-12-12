From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unit: enable sanboxing
Date: Thu, 12 Dec 2019 14:38:03 +0000
Message-ID: <75384.rc357179274@nixpkgs.nixlore.dev>
In-Reply-To: <75384.patch.e1e0059667ec@nixpkgs.nixlore.dev>
References: <75384@nixpkgs.nixlore.dev> <75384.patch.e1e0059667ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75384#discussion_r357179274
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -94,22 +94,39 @@ in {
>        path = with pkgs; [ curl ];
>        preStart = ''
>          test -f '/run/unit/control.unit.sock' || rm -f '/run/unit/control.unit.sock'

We can stop removing stuff in `/run/unit/*`, now that `RuntimeDirectoryPreserve` isn't set anymore, the directory is empty during start.
