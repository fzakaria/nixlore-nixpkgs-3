From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tacacs+: init 4.0.4.28
Date: Sun, 01 Sep 2019 12:40:18 +0000
Message-ID: <64595.rc319758091@nixpkgs.nixlore.dev>
In-Reply-To: <64595.patch.b1bf3a811d6f@nixpkgs.nixlore.dev>
References: <64595@nixpkgs.nixlore.dev> <64595.patch.b1bf3a811d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64595#discussion_r319758091
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tacacs+/default.nix b/pkgs/servers/tacacs+/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  nativeBuildInputs = [ flex bison ];
> +  buildInputs = [ tcp_wrappers perl ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A protocol for authentication, authorization and accounting (AAA) services for routers and network devices";
> +    homepage = "http://www.shrubbery.net/tac_plus/";
> +    license = [ "free" ];

-> `license = licenses.free;` please.
