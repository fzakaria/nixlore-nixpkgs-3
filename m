From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionbalance: init at 0.2.0
Date: Mon, 15 Jun 2020 16:19:57 +0000
Message-ID: <82638.rc440294210@nixpkgs.nixlore.dev>
In-Reply-To: <82638.rc440285157@nixpkgs.nixlore.dev>
References: <82638@nixpkgs.nixlore.dev> <82638.rc440285157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82638#discussion_r440294210
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onionbalance/default.nix b/pkgs/tools/security/onionbalance/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "asn-d6";
> +    repo = "onionbalance";
> +    rev =  version;
> +    sha256 = "0v2rrc7y6blxvsxg04yqn81sjwymi09wwm7mdgmh53zc0ryh9zv6";
> +  };
> +
> +  buildInputs = [ setuptools setproctitle stem future pyyaml cryptography pycrypto ];

It also needs setuptools in the propagatedBuildInputs. sorry for that
