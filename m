From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Merge pull request #78615 from msteen/bitwarden_rs
Date: Tue, 28 Jan 2020 16:24:58 +0000
Message-ID: <78615.rc371910375@nixpkgs.nixlore.dev>
In-Reply-To: <78615.rc371890473@nixpkgs.nixlore.dev>
References: <78615@nixpkgs.nixlore.dev> <78615.rc371890473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78615#discussion_r371910375
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -791,6 +791,9 @@ in
>    bitwarden_rs = callPackage ../tools/security/bitwarden_rs {
>      inherit (darwin.apple_sdk.frameworks) Security CoreServices;
>    };
> +  bitwarden_rs-sqlite = bitwarden_rs.override { dbBackend = "sqlite"; };

I thought it best to just be explicit about it, but its true that most packages denote the default like that there as well (besides the package definition itself `dbBackend ? "sqlite"`), so I will change it.
