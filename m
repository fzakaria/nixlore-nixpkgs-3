From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] astroid: init at 0.6
Date: Sun, 01 Jan 2017 08:36:39 +0000
Message-ID: <21558.rc94281213@nixpkgs.nixlore.dev>
In-Reply-To: <21558.patch.3933717551fe@nixpkgs.nixlore.dev>
References: <21558@nixpkgs.nixlore.dev> <21558.patch.3933717551fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21558#discussion_r94281213
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "astroid-${version}";
> +  version = "0.6";
> +
> +  src = fetchurl {
> +    url = "https://github.com/astroidmail/astroid/archive/v${version}.tar.gz";
> +    sha256 = "1d1ivn3vaddlz6bxcgifw4n5jaf7d8y35kk1a457gdq9n1mq87mr";
> +  };

Please use `fetchFromGitHub` here with `rev = version;`
