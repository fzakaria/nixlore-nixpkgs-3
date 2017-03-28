From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 19:31:40 +0000
Message-ID: <22098.rc108516380@nixpkgs.nixlore.dev>
In-Reply-To: <22098.rc108479424@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.rc108479424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r108516380
X-GitHub-Login: dtzWill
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

I was unable to convince their build scripts to use an external LLVM.  I believe their versions of these components are very similar but haven't tried sorting out differences (especially since I don't think they're based on a particular fixed release).  Without more insight into the differences I'd be reluctant to use anything other than their vendor'd LLVM due to concerns about possible subtle behavioral differences from other "Swift 3.1" implementations.

That said, even breaking this huge build into pieces would be awfully nice :).
