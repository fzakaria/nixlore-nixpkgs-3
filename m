From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 17:08:59 +0000
Message-ID: <22098.rc108479424@nixpkgs.nixlore.dev>
In-Reply-To: <22098.patch.ecae31a50cf1@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.patch.ecae31a50cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r108479424
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +
> +sources = {
> +    clang = fetch {
> +      repo = "swift-clang";
> +      sha256 = "0820mx1ghfnk4p5595r1f313y1699jwi61zghfbwak5wgwgy7n4x";
> +    };
> +    llvm = fetch {
> +      repo = "swift-llvm";

Do you know if it really needs its own custom llvm or if it can use our pre-existing packages? I fear that we'll be missing patches and it'll reach out to all sorts of impure locations as a result.
