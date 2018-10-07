From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] howl: init at 0.5.3
Date: Sun, 07 Oct 2018 10:48:39 +0000
Message-ID: <47979.rc223208596@nixpkgs.nixlore.dev>
In-Reply-To: <47979.rc223193597@nixpkgs.nixlore.dev>
References: <47979@nixpkgs.nixlore.dev> <47979.rc223193597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47979#discussion_r223208596
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/howl/default.nix b/pkgs/applications/editors/howl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/howl-editor/howl/releases/download/0.5.3/howl-0.5.3.tgz";
> +    sha256 = "0gnc8vr5h8mwapbcqc1zr9la62rb633awyqgy8q7pwjpiy85a03v";
> +  };
> +
> +  sourceRoot = "./${name}/src";
> +  installFlags = [ "PREFIX=$(out)" ];

The Makefile sets the PREFIX value to "/usr/local" if not explicitly overridden: https://github.com/howl-editor/howl/blob/0.5.3/src/Makefile#L1

I added a comment.
