From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpdump: init at 2017-09-29
Date: Mon, 16 Oct 2017 08:00:05 +0000
Message-ID: <30461.rc144776646@nixpkgs.nixlore.dev>
In-Reply-To: <30461.patch.869cea0329aa@nixpkgs.nixlore.dev>
References: <30461@nixpkgs.nixlore.dev> <30461.patch.869cea0329aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30461#discussion_r144776646
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bgpdump/default.nix b/pkgs/tools/networking/bgpdump/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    autoconf
> +    ./configure --prefix=$out
> +  '';
> +
> +  meta = {
> +    homepage = https://bitbucket.org/ripencc/bgpdump/wiki/Home;
> +    description = ''Analyze dump files produced by Zebra/Quagga or MRT'';
> +    license = stdenv.lib.licenses.free;

I think we can put `license = stdenv.lib.licenses.hpnd` for this, the license looks largely the same and is only missing two small sentences at the end of the first paragraph about warranty and suitability, which is what the second paragraph is about anyway.
