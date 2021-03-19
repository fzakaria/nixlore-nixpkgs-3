From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt-trim: Init at 2020-02-26
Date: Fri, 19 Mar 2021 09:21:01 +0000
Message-ID: <81110.rc597520220@nixpkgs.nixlore.dev>
In-Reply-To: <81110.patch.a8851a396112@nixpkgs.nixlore.dev>
References: <81110@nixpkgs.nixlore.dev> <81110.patch.a8851a396112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81110#discussion_r597520220
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt-trim/default.nix b/pkgs/applications/networking/mailreaders/mutt-trim/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo   = "mutt-trim";
> +    rev    = "eeaacb886f78b00e704cb06faec7fd7d2dbb7caa";
> +    sha256 = "0bl6msck0skys0vaaajax1ghbsidi6yvqzz8ns0vry41gmbyd176";
> +  };
> +
> +  propagatedBuildInputs = [ perl ];
> +
> +  buildPhase = null;

Not needed I think, stdenv will not do anything even without this.
