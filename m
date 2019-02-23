From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcptrace: init at 6.6.7
Date: Sat, 23 Feb 2019 02:40:12 +0000
Message-ID: <56160.rc259561725@nixpkgs.nixlore.dev>
In-Reply-To: <56160.rc259472810@nixpkgs.nixlore.dev>
References: <56160@nixpkgs.nixlore.dev> <56160.rc259472810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56160#discussion_r259561725
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcptrace/default.nix b/pkgs/tools/networking/tcptrace/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "1g8hd6sqwf1f41am5m30kyy0i4wmdzy9ssj7g64s0g4ka500lf33";
> +  };
> +in stdenv.mkDerivation {
> +  inherit name version;
> +
> +  srcs         = [ origSrc debianPatches ];
> +  buildInputs  = [ libpcap ];
> +  installPhase = "make BINDIR=$out/bin MANDIR=$out/share/man install";

Ooh, I tried to do that but didn't know about `placeholder`.  Thanks!
