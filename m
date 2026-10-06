From: "divyacote" <divyacote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tastytrade: init at 0.83.0
Date: Tue, 06 Oct 2026 02:31:11 +0000
Message-ID: <570601.rc4190936553@nixpkgs.nixlore.dev>
In-Reply-To: <570601.rc4188606603@nixpkgs.nixlore.dev>
References: <570601@nixpkgs.nixlore.dev> <570601.rc4188606603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570601#discussion_r4190936553
X-GitHub-Login: divyacote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006023111.hbO61dlfh-uQkfNPfrPqA5M8TW88cTDQJMSXzHuRRcE@z>

> diff --git a/pkgs/by-name/ta/tastytrade/package.nix b/pkgs/by-name/ta/tastytrade/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    url = "https://download.tastytrade.com/desktop-2.0/tastytrade-linux-x86_64-${version}.AppImage";
> +    hash = "sha512-rCsb3UvaBc6vmcRwWW6jBsem+d6g8TStudx6kFHtpHhF3VJkoqei2c3MEZvCaej+I58WmISSuZ+8nJrvfSGkCA==";
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;

Done in dc81b30.
