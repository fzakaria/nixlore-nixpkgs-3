From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock-effects: init at 1.6.0
Date: Fri, 28 Feb 2020 22:07:22 +0000
Message-ID: <81306.rc385944647@nixpkgs.nixlore.dev>
In-Reply-To: <81306.patch.a80f8d47dc2f@nixpkgs.nixlore.dev>
References: <81306@nixpkgs.nixlore.dev> <81306.patch.a80f8d47dc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81306#discussion_r385944647
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "swaylock-effects";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mortie";
> +    repo = "swaylock-effects";
> +    rev = "edac98443bffe351a5e095cd625c95c6e8d6bfe5";

```suggestion
    rev = "v${version}";
```
