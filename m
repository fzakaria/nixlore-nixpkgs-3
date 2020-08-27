From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpq4: init at 0.0.6
Date: Thu, 27 Aug 2020 18:15:44 +0000
Message-ID: <86072.rc478607716@nixpkgs.nixlore.dev>
In-Reply-To: <86072.patch.c463b54051f2@nixpkgs.nixlore.dev>
References: <86072@nixpkgs.nixlore.dev> <86072.patch.c463b54051f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86072#discussion_r478607716
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bgpq4/default.nix b/pkgs/tools/networking/bgpq4/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "bgpq4";
> +  version = "0.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "bgp";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
