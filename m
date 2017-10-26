From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg321: add pkg option to set libao default audio driver
Date: Thu, 26 Oct 2017 07:32:38 +0000
Message-ID: <30812.rc147063789@nixpkgs.nixlore.dev>
In-Reply-To: <30812.patch.0daf2e22cb5b@nixpkgs.nixlore.dev>
References: <30812@nixpkgs.nixlore.dev> <30812.patch.0daf2e22cb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30812#discussion_r147063789
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg321/default.nix b/pkgs/applications/audio/mpg321/default.nix
> @@ -12,6 +16,8 @@ stdenv.mkDerivation rec {
>    hardeningDisable = [ "format" ];
>  
>    configureFlags = [
> +    (stdenv.lib.optional (defaultAudio != null)
> +      "--with-default-audio=${defaultAudio}")

The `optional` function returns a list so I think this actually should be something like
```
  configureFlags = [
    ("--enable-alsa=" + (if stdenv.isLinux then "yes" else "no"))
  ] ++ stdenv.lib.optional (defaultAudio != null)
    "--with-default-audio=${defaultAudio}";
```
