From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dante: add darwin support
Date: Wed, 11 Sep 2019 00:03:39 +0000
Message-ID: <68418.rc323011569@nixpkgs.nixlore.dev>
In-Reply-To: <68418.rc322759944@nixpkgs.nixlore.dev>
References: <68418@nixpkgs.nixlore.dev> <68418.rc322759944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68418#discussion_r323011569
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
> @@ -11,15 +11,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  configureFlags = [
> -    "--with-libc=libc.so.6"
> -  ];
> +  configureFlags = if stdenv.isDarwin then ["--with-libc=libc.dylib"]
> +                                      else ["--with-libc=libc.so.6"];
> +
> +  dontAddDisableDepTrack = stdenv.lib.optional stdenv.isDarwin true;

Yeah, `/usr` paths are worrying. I know some measure of impurity is required on darwin, but I don't think it's to that degree. I'm really not sure why dependency tracking is causing this degree of changes.

Can you give it a try without `dontAddDisableDepTrack`, and with the below changes? This should regenerate the autoconf scripts.
```nix
stdenv.mkDerivation rec {
  ...
  postPatch = ''
    sed -i -e '/^PATH/d' include/redefgen.sh
  '';
  nativeBuildInputs = [
    autoreconfHook
  ];
}
```
