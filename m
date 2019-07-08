From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: fix build by not generating 64bit efi on 32bit systems
Date: Mon, 08 Jul 2019 16:17:58 +0000
Message-ID: <64437.rc301182958@nixpkgs.nixlore.dev>
In-Reply-To: <64437.patch.c0b2c6973636@nixpkgs.nixlore.dev>
References: <64437@nixpkgs.nixlore.dev> <64437.patch.c0b2c6973636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64437#discussion_r301182958
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
> @@ -5,8 +5,7 @@
>  let
>    date = "20190318";
>    rev = "ebf2eaf515e46abd43bc798e7e4ba77bfe529218";
> -  targets = [
> -    "bin-x86_64-efi/ipxe.efi"
> +  targets = (lib.optional stdenv.is64bit "bin-x86_64-efi/ipxe.efi") ++ [

Should be ```isx86_64``` to avoid including aarch64
