From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: fix malformed meta.maintainers
Date: Mon, 19 Aug 2019 07:04:37 +0000
Message-ID: <66842.rc315062818@nixpkgs.nixlore.dev>
In-Reply-To: <66842.patch.0281599ad264@nixpkgs.nixlore.dev>
References: <66842@nixpkgs.nixlore.dev> <66842.patch.0281599ad264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66842#discussion_r315062818
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shamir-mnemonic/default.nix b/pkgs/development/python-modules/shamir-mnemonic/default.nix
> @@ -17,6 +17,6 @@ buildPythonPackage rec {
>      description = "Reference implementation of SLIP-0039";
>      homepage = "https://github.com/trezor/python-shamir-mnemonic";
>      license = lib.licenses.mit;

You might also want to change `meta` to `meta = with lib;` (as you did with pkgs/development/python-modules/trezor/default.nix) to keep it consistent (so we could omit lib. in licenses and maintainers). I'd be really grateful for this change!
