From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.discordpy: Use websockets==3.4
Date: Mon, 29 Jan 2018 17:07:48 +0000
Message-ID: <34353.rc164497037@nixpkgs.nixlore.dev>
In-Reply-To: <34353.patch.ec7c21c77505@nixpkgs.nixlore.dev>
References: <34353@nixpkgs.nixlore.dev> <34353.patch.ec7c21c77505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34353#discussion_r164497037
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
> @@ -1,22 +1,27 @@
> [...]
>  , withVoice ? true, libopus
> -, asyncio
> -, aiohttp
> -, websockets
> -, pynacl
>  }:
>  
>  let

The purpose of `python-packages.nix` is to provide a coherent set of packages that work together. We cannot have any overrides inside `python-packages.nix` because that may cause collisions. In this case we likely have to mark the package as broken.
