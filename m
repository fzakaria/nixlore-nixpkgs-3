From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Mon, 09 Mar 2020 00:10:33 +0000
Message-ID: <75312.rc389421497@nixpkgs.nixlore.dev>
In-Reply-To: <75312.rc383026315@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.rc383026315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r389421497
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  buildInputs = [ ncurses ];
> +  patches = [
> +    ./patches/adjust-bash-completion-script.patch
> +    ./patches/fix-spelling-errors.patch
> +    ./patches/multipart-ascii.patch
> +  ];
> +  src = fetchurl {
> +    url = "http://marmaro.de/prog/mmh/files/mmh-${version}.tar.gz";

Why, I agree that given that Nix does not have provisions to check GPG signatures, git is not less secure, but more convenient.

But git server on `marmaro.de` is slow, very slow, so let's keep using tarballs.
