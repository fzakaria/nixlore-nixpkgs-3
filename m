From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Tue, 10 Sep 2019 20:50:48 +0000
Message-ID: <68453.rc322955792@nixpkgs.nixlore.dev>
In-Reply-To: <68453.patch.1c7d3389e43b@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev> <68453.patch.1c7d3389e43b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#discussion_r322955792
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/next/default.nix b/pkgs/applications/networking/browsers/next/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "atlas-engineer";
> +    repo = "next";
> +    rev = version;
> +    sha256 = "01fn1f080ydk0wj1bwkyakqz93bdq9xb5x8qz820jpl9id17bqgj";
> +  };
> +
> +  next-gtk-webkit = stdenv.mkDerivation rec {

i feel like this should be broken out into it's own file/package. you could still do:
```
inherit (next) src version;
```
