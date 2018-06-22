From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnirehtet: init at 2.2.1
Date: Fri, 22 Jun 2018 15:04:50 +0000
Message-ID: <42373.rc197474958@nixpkgs.nixlore.dev>
In-Reply-To: <42373.patch.f5307941ccc8@nixpkgs.nixlore.dev>
References: <42373@nixpkgs.nixlore.dev> <42373.patch.f5307941ccc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42373#discussion_r197474958
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gnirehtet/default.nix b/pkgs/tools/networking/gnirehtet/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      rev = "v${version}";
> +      sha256 = "1mv8nq4422k2d766qjqqnqp47qzzbbvlwhdni0k6w4nmd3m5cnd9";
> +  };
> +  sourceRoot = "source/relay-rust";
> +  cargoSha256 = "11qf9n6h6akvb0rbmsgdlfmypkbnas8ss1cs7i8w19mh7524n0v5";
> +
> +  patchPhase = ''
> +    substituteInPlace src/main.rs \

It would be better to use an actual patch file (through `substituteAll`) so it is noticed when the substitution no longer works.
