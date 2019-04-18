From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Thu, 18 Apr 2019 17:23:35 +0000
Message-ID: <56281.rc276758354@nixpkgs.nixlore.dev>
In-Reply-To: <56281.patch.3afa626b43d4@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.patch.3afa626b43d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r276758354
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -102,7 +102,7 @@ rec {
>        in
>          if final.parsed.kernel.name == pkgs.stdenv.hostPlatform.parsed.kernel.name &&
>             pkgs.stdenv.hostPlatform.isCompatible final
> -        then "${pkgs.runtimeShell} -c"
> +        then "${pkgs.runtimeShell} -c '$@' --"

You might want `"${pkgs.runtimeShell} -c '\"$@\"' --"` actually, but I'm just guessing.
