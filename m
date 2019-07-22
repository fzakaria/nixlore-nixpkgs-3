From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helio-workstation: init at 2.2
Date: Mon, 22 Jul 2019 12:34:22 +0000
Message-ID: <65238.rc305820286@nixpkgs.nixlore.dev>
In-Reply-To: <65238.patch.03603200540d@nixpkgs.nixlore.dev>
References: <65238@nixpkgs.nixlore.dev> <65238.patch.03603200540d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65238#discussion_r305820286
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/helio-workstation/default.nix b/pkgs/applications/audio/helio-workstation/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "helio-workstation";
> +  version = "2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "helio-fm";
> +    repo = "helio-workstation";
> +    rev = "${version}";

```suggestion
    rev = version;
```
