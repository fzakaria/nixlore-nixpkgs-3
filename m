From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluejeans-gui: use patchShebangs, add me to maintainers
Date: Mon, 05 Aug 2019 18:11:41 +0000
Message-ID: <66091.rc310728101@nixpkgs.nixlore.dev>
In-Reply-To: <66091.rc310708324@nixpkgs.nixlore.dev>
References: <66091@nixpkgs.nixlore.dev> <66091.rc310708324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66091#discussion_r310728101
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bluejeans/default.nix b/pkgs/applications/networking/instant-messengers/bluejeans/default.nix
> @@ -36,14 +36,15 @@ stdenv.mkDerivation rec {
> [...]
> +    patchShebangs $out
>    '';
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "Video, audio, and web conferencing that works together with the collaboration tools you use every day.";
> -    license = stdenv.lib.licenses.unfree;
> +    homepage = http://www.bluejeans.com;

@srhb Oh thanks! This was copypasta from my very old failed attempt to implement this bluejeans package. Also switched to https.
