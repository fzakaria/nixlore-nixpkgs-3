From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleconsole
Date: Wed, 10 Oct 2018 02:33:26 +0000
Message-ID: <48108.rc223920302@nixpkgs.nixlore.dev>
In-Reply-To: <48108.patch.6327ba8fbd47@nixpkgs.nixlore.dev>
References: <48108@nixpkgs.nixlore.dev> <48108.patch.6327ba8fbd47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48108#discussion_r223920302
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/teleconsole/default.nix b/pkgs/tools/misc/teleconsole/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.4.0";
> +
> +  goPackagePath = "github.com/gravitational/teleconsole";
> +
> +  src = fetchFromGitHub {
> +    owner = "gravitational";
> +    repo = "teleconsole";
> +    rev = "93261ac31763bf6a0a31762c22f4cc6946a7c876";

You can just do `rev = version;` here since there's the tag.
