From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfitsio: 3.430 -> 3.450
Date: Sun, 12 May 2019 11:21:43 +0000
Message-ID: <61242.rc283132171@nixpkgs.nixlore.dev>
In-Reply-To: <61242.rc283126312@nixpkgs.nixlore.dev>
References: <61242@nixpkgs.nixlore.dev> <61242.rc283126312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61242#discussion_r283132171
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cfitsio/default.nix b/pkgs/development/libraries/cfitsio/default.nix
> @@ -1,19 +1,32 @@
> [...]
> +    sha256 = "0bmrkw6w65zb0k3mszaaqy1f4zjm2hl7njww74nb5v38wvdi4q5z";
>    };
>  
> +  buildInputs = [ bzip2 ];
> +
>    patches = [ ./darwin-curl-config.patch ./darwin-rpath-universal.patch ];
>  
> +  configureFlags = stdenv.lib.optional (bzip2 != null) "--with-bzip2=${bzip2.dev}";

Much better, thanks! I didn't realize the bzip2 headers could be resolved via `NIX_CFLAGS_COMPILE`, which was why I used `bzip2.dev`.
