From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluent-bit: init at 1.0.6
Date: Sat, 04 May 2019 03:47:40 +0000
Message-ID: <60887.rc280968003@nixpkgs.nixlore.dev>
In-Reply-To: <60887.patch.361c26316479@nixpkgs.nixlore.dev>
References: <60887@nixpkgs.nixlore.dev> <60887.patch.361c26316479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60887#discussion_r280968003
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "1.0.6";
> +  buildInputs = [ cmake ];
> +  builder = ./builder.sh;
> +
> +  meta = with stdenv.lib; {
> +    description = "fluentbit";
> +    homepage = "https://fluentbit.io";
> +    maintainers = [ maintainers.samrose ];

You'll need to add yourself as an entry to maintainers/maintainer-list.nix, though please do this in a separate commit.
