From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix 1.55 build on macOS
Date: Tue, 16 Apr 2019 05:11:52 +0000
Message-ID: <59508.rc275631347@nixpkgs.nixlore.dev>
In-Reply-To: <59508.rc275486761@nixpkgs.nixlore.dev>
References: <59508@nixpkgs.nixlore.dev> <59508.rc275486761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59508#discussion_r275631347
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -104,7 +104,10 @@ stdenv.mkDerivation {
>    patchFlags = "";
>  
>    patches = patches
> -    ++ optional stdenv.isDarwin ./darwin-no-system-python.patch;
> +  ++ optional stdenv.isDarwin (
> +    if version == "1.55.0"
> +    then ./darwin-1.55-no-system-python.patch
> +    else ./darwin-no-system-python.patch);

> Did you check any other boost versions?

Yup. They all build on my macOS 10.12 laptop:

    $ nix-build -A boost155 -A boost159 -A boost160 -A boost162 -A boost163 -A boost164 -A boost165 -A boost166 -A boost167 -A boost168 -A boost169

> Should we move this out from "generic.nix" to "1.55.nix", "1.59.nix" and so on..?

I'm fine doing that, but I think that'd end up dirtier than what I implemented here.
