From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: init at 4.1.4
Date: Sat, 06 Jul 2019 14:32:10 +0000
Message-ID: <64166.rc300832999@nixpkgs.nixlore.dev>
In-Reply-To: <64166.r258591154@nixpkgs.nixlore.dev>
References: <64166@nixpkgs.nixlore.dev> <64166.r258591154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64166#discussion_r300832999
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprelude/default.nix b/pkgs/development/libraries/libprelude/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +in
> +stdenv.mkDerivation rec {
> +  name = "libprelude-${version}";
> +  version = "4.1.0";
> +
> +  src = fetchurl {
> +    url = "https://www.prelude-siem.org/attachments/download/831/libprelude-4.1.0.tar.gz";

```suggestion
    url = "https://www.prelude-siem.org/attachments/download/831/${name}.tar.gz";
```
