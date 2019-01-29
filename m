From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Tue, 29 Jan 2019 22:14:03 +0000
Message-ID: <54739.rc252040363@nixpkgs.nixlore.dev>
In-Reply-To: <54739.patch.375020cf9913@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev> <54739.patch.375020cf9913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#discussion_r252040363
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
> @@ -127,14 +127,16 @@ in
> [...]
>      in {
>        after = [ "network.target" ];
>        description = "Firefox Sync Server";
>        wantedBy = [ "multi-user.target" ];
> -      path = [ pkgs.coreutils syncServerEnv ];
> +      path = [
> +        pkgs.coreutils
> +        (pkgs.python.withPackages (ps: [ pkgs.syncserver ps.pasteScript ps.requests ]))

Even though this does not look right, let's keep it that way. The bepasty module uses a similar approach.
