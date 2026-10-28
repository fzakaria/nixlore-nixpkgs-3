From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Wed, 28 Oct 2026 12:58:48 +0000
Message-ID: <578640.rc4400817604@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4400817604
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028125848.5TtComycTB0jrI81Ys_lpgqJdHGY4BYdGC-qCz0pJxY@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +              cp -r --reflink=auto vendor $out
> +            ''
> +        }
> +
> +        if ! [ "$(ls -A $out)" ]; then
> +          echo "vendor folder is empty, please set 'vendorHash = null;' in your expression"
> +          exit 10
> +        fi

Even though the design decision wasn't made by this PR, I would argue that skipping the deletion when no modules are vendored is still a correct behaviour, and a warning should suffice.
