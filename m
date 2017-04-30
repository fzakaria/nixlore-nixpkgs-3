From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: init at 1.4.7
Date: Sun, 30 Apr 2017 17:35:32 +0000
Message-ID: <23080.rc114080286@nixpkgs.nixlore.dev>
In-Reply-To: <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
References: <23080@nixpkgs.nixlore.dev> <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23080#discussion_r114080286
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    done
> +  '';
> +
> +  # Has no tests
> +  doCheck = false;
> +
> +  # # Has no docs output
> +  # outputs = [ "out" ];

I think Perl packages are expected to have `devdoc` output, but there is none in this case, which causes the failure.
