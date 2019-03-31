From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: Add chromecast support; libmicrodns: Init at 0.0.10
Date: Sun, 31 Mar 2019 02:49:42 +0000
Message-ID: <58588.rc270648086@nixpkgs.nixlore.dev>
In-Reply-To: <58588.patch.98e24eb258d7@nixpkgs.nixlore.dev>
References: <58588@nixpkgs.nixlore.dev> <58588.patch.98e24eb258d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58588#discussion_r270648086
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmicrodns/default.nix b/pkgs/development/libraries/libmicrodns/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  version = "0.0.10";
> +  name = "libmicrodns-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "videolabs";
> +    repo = "libmicrodns";

```suggestion
    repo = pname;
```
