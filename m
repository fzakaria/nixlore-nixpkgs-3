From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add QA documentation
Date: Tue, 12 Nov 2019 16:32:45 +0000
Message-ID: <73296.rc345311968@nixpkgs.nixlore.dev>
In-Reply-To: <73296.rc345306598@nixpkgs.nixlore.dev>
References: <73296@nixpkgs.nixlore.dev> <73296.rc345306598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73296#discussion_r345311968
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_39_0.nix b/pkgs/development/compilers/rust/1_39_0.nix
> @@ -1,3 +1,8 @@
> +# After updating check ...
> +# 1. if rustc can produce rust binaries on x86_64-linux, aarch64-linux and x86_64-darwin:

@GrahamcOfBorg usually can build this in time. For aarch64 we have a beefy community builder: https://github.com/nix-community/aarch64-build-box
which I have access to and usually try to build upgrades there and post the result back to the pr thread. For macOS alternatively I have a bunch of nixpkgs maintainer that I can ping instead. We followed this pattern for a while until you started merging rust upgrades without testing.
