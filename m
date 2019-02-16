From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxtyping: init at 1.8.3
Date: Sat, 16 Feb 2019 03:04:58 +0000
Message-ID: <55490.rc257443411@nixpkgs.nixlore.dev>
In-Reply-To: <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
References: <55490@nixpkgs.nixlore.dev> <55490.patch.773bd62dc916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55490#discussion_r257443411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/t4kcommon/default.nix b/pkgs/games/t4kcommon/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "0.1.1";
> +  name = "t4kcommon-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "tux4kids";
> +    repo = "t4kcommon";
> +    rev = "ade707815de62d8816723ed6de57cc7955414b5d";

```suggestion
    rev = "upstream/${version}";
```
