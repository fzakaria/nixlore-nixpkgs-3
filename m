From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc: 1.10.7 -> 1.10.10
Date: Sun, 10 May 2020 20:26:12 +0000
Message-ID: <87500.rc422695867@nixpkgs.nixlore.dev>
In-Reply-To: <87500.patch.ffa833800414@nixpkgs.nixlore.dev>
References: <87500@nixpkgs.nixlore.dev> <87500.patch.ffa833800414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87500#discussion_r422695867
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -9,12 +9,14 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "198vsnh6j0nv9d7msnvw6qr1bzf0nffjsz7clm11bs7fh3ri3qxp";
> +  src = fetchFromGitHub {
> +    owner = "kellyjonbrazil";
> +    repo = "jc";
> +    rev = "2c1935115de03a28fe92674b04b2542b0eccb8fe";

```suggestion
    rev = "v${version}";
```
