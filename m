From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpssh: init at 1.3.3
Date: Wed, 05 Jun 2019 02:47:12 +0000
Message-ID: <62662.rc290565037@nixpkgs.nixlore.dev>
In-Reply-To: <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
References: <62662@nixpkgs.nixlore.dev> <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62662#discussion_r290565037
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mpssh/default.nix b/pkgs/tools/networking/mpssh/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    sha256 = "0iibzb9qrwf9wsmp2b8j76qw66ql8fw5jx02x82a22fsaznb5dng";
> +    rev = "${version}";
> +    repo = "${pname}";
> +    owner = "ndenev";
> +  };
> +
> +  buildInputs = [ openssh which];

Would be better to override `SSHPATH` and `SCPPATH` explicitly instead of relying on `which`, no?

See comment below about `makeFlags`.
