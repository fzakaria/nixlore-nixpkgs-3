From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.4 -> 1.12.6
Date: Fri, 25 Jan 2019 17:47:43 +0000
Message-ID: <54583.rc251072554@nixpkgs.nixlore.dev>
In-Reply-To: <54583.rc251065575@nixpkgs.nixlore.dev>
References: <54583@nixpkgs.nixlore.dev> <54583.rc251065575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54583#discussion_r251072554
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/newsreaders/liferea/default.nix b/pkgs/applications/networking/newsreaders/liferea/default.nix
> @@ -6,13 +6,13 @@
> [...]
>    pname = "liferea";
> -  version = "1.12.4";
> +  version = "1.12.6";
>  in stdenv.mkDerivation rec {
> -  name = "${pname}-${version}";
> +  name = "${pname}-${version}b";
>  
>    src = fetchurl {

The following snippet should do it:
```nix
  src = fetchFromGitHub {
    owner = "lwindolf";
    repo = "liferea";
    rev = "v${version}";
    sha256 = "sha256:03pr1gmiv5y0i92bkhcxr8s311ll91chz19wb96jkixx32xav91d";
  };
```

Then you also should replace `fetchurl` with `fetchFromGitHub` in the inputs to the derivation.

And then it would be nice to have it all squashed together to one single commit :-)
