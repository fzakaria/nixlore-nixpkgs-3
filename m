From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: allow alternate compression methods
Date: Mon, 19 Mar 2018 14:11:10 +0000
Message-ID: <37288.rc175447488@nixpkgs.nixlore.dev>
In-Reply-To: <37288.rc175446664@nixpkgs.nixlore.dev>
References: <37288@nixpkgs.nixlore.dev> <37288.rc175446664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37288#discussion_r175447488
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.nix b/nixos/lib/make-system-tarball.nix
> @@ -21,14 +21,33 @@
> [...]
> +    bzip2 = ".bz2";
> +    lzma = ".lzma";
> +    none = "";
> +  };
> +  inputMap = {
> +    inherit xz pixz gzip pigz bzip2 lzma;
> +    none = null;
> +  };

i could also just add some more arguments, that default to looking things up in the map, so you can bypass the map easily?
