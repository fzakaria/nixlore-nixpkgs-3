From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-tool: init at 0.9.0
Date: Sat, 22 Jun 2019 22:04:20 +0000
Message-ID: <63655.rc296458479@nixpkgs.nixlore.dev>
In-Reply-To: <63655.patch.c9fe80a67f16@nixpkgs.nixlore.dev>
References: <63655@nixpkgs.nixlore.dev> <63655.patch.c9fe80a67f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63655#discussion_r296458479
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia-tool/default.nix b/pkgs/tools/security/sequoia-tool/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "sequoia-pgp";
> +    repo = "sequoia";
> +    rev = "v${version}";
> +    sha256 = "19k3vsaz0iqm0qxqadlfsnrnprn4lrb8078mm2if3gq7klb5csjb";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig clang libclang ];
> +  buildInputs = [ capnproto nettle openssl sqlite ];

To get this building under darwin, add `++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security` to the `buildInputs`.
