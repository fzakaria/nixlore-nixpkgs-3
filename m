From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retext: init at 7.0.4
Date: Sat, 23 Mar 2019 06:33:16 +0000
Message-ID: <57766.rc268384340@nixpkgs.nixlore.dev>
In-Reply-To: <57766.patch.4b1d08558cee@nixpkgs.nixlore.dev>
References: <57766@nixpkgs.nixlore.dev> <57766.patch.4b1d08558cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57766#discussion_r268384340
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/retext/default.nix b/pkgs/applications/editors/retext/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    repo = "retext";
> +    rev = "${version}";
> +    sha256 = "1zcapywspc9v5zf5cxqkcy019np9n41gmryqixj66zsvd544c6si";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ makeWrapper pythonEnv ];

I'd expect `makeWrapper` to be strictly build-time, i.e., `nativeBuildInputs`
