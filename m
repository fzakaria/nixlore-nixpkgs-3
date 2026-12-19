From: "jim-ww" <jim-ww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Sat, 19 Dec 2026 12:20:27 +0000
Message-ID: <554077.rc4987798003@nixpkgs.nixlore.dev>
In-Reply-To: <554077.rc4986596259@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.rc4986596259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r4987798003
X-GitHub-Login: jim-ww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    hash = "sha256-TPgKI/968IrwSSOOUSDgAX5JqS1G2LACItokXNdqiz4=";
> +  };
> +
> +  vendorHash = "sha256-XZIz+lE2/2RlZ9L3ekjJb35RhXfxXyqezKvGuk74tMQ=";
> +
> +  subPackages = [
> +    "."
> +  ];

subPackages isn't the default, without it gen tools got installed too. switched to excludedPackages.
