From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngrok: enable darwin build
Date: Wed, 04 Apr 2018 10:25:28 +0000
Message-ID: <38337.rc179092549@nixpkgs.nixlore.dev>
In-Reply-To: <38337.rc179043188@nixpkgs.nixlore.dev>
References: <38337@nixpkgs.nixlore.dev> <38337.rc179043188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38337#discussion_r179092549
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ngrok-2/default.nix b/pkgs/tools/networking/ngrok-2/default.nix
> @@ -1,31 +1,38 @@
> [...]
> -  } else if stdenv.system == "x86_64-linux" then fetchurl {
> +  } else if stdenv.isLinux && stdenv.isx86_64 then fetchurl {
>      url = "https://bin.equinox.io/c/4VmDzA7iaHb/ngrok-stable-linux-amd64.tgz";
>      sha256 = "1mn9iwgy6xzrjihikwc2k2j59igqmph0cwx17qp0ziap9lp5xxad";
> +  } else if stdenv.isDarwin then fetchurl {
> +    url = "https://bin.equinox.io/c/4VmDzA7iaHb/ngrok-stable-darwin-386.zip";
> +    sha256 = "0yfd250b55wcpgqd00rqfaa7a82f35fmybb31q5xwdbgc2i47pbh";
>    } else throw "platform ${stdenv.system} not supported!";

Like this ee6d0a7025df93ee93142de0c25264c586b125c7 instead of the if/else statements, but it's mostly personal preference you don't have to change it.
