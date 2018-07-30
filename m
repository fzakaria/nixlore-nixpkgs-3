From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Bitcoin and its MiniUPnPc dependency
Date: Mon, 30 Jul 2018 15:56:26 +0000
Message-ID: <44214.rc206224882@nixpkgs.nixlore.dev>
In-Reply-To: <44214.rc206014852@nixpkgs.nixlore.dev>
References: <44214@nixpkgs.nixlore.dev> <44214.rc206014852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44214#discussion_r206224882
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
> @@ -27,8 +27,8 @@ let
>      };
>  in {
>    miniupnpc_2 = generic {
> -    version = "2.0.20171212";
> -    sha256 = "0za7pr6hrr3ajkifirhhxfn3hlhl06f622g8hnj5h8y18sp3bwff";
> +    version = "2.0.20180203";

Right, I should have written about this.  I'm being somewhat conservative here.  This isn't the latest version of miniupnpc; however it is the version of miniupnpc that Bitcoin Core currently ships with (see https://github.com/bitcoin/bitcoin/blob/master/doc/dependencies.md).  I'm not opposed to moving to the latest, but this was the minimum version bump that is needed to bring it inline with what Bitcoin Core is using.
