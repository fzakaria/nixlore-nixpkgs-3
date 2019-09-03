From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: init at 4.10
Date: Tue, 03 Sep 2019 06:27:52 +0000
Message-ID: <67836.rc320107025@nixpkgs.nixlore.dev>
In-Reply-To: <67836.rc320079237@nixpkgs.nixlore.dev>
References: <67836@nixpkgs.nixlore.dev> <67836.rc320079237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67836#discussion_r320107025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  } // args);
> +
> +  utils = {
> +    msrtool = generic {
> +      pname = "msrtool";
> +      meta.description = "Dump chipset-specific MSR registers";
> +      buildInputs = [ pciutils zlib ];
> +      preConfigure = "export INSTALL=install";

Yes, it ignores it when it comes as a parameter, but uses it when it's in the environment.
