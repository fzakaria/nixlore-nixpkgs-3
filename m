From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add QA documentation
Date: Tue, 12 Nov 2019 16:28:29 +0000
Message-ID: <73296.rc345309383@nixpkgs.nixlore.dev>
In-Reply-To: <73296.rc345308153@nixpkgs.nixlore.dev>
References: <73296@nixpkgs.nixlore.dev> <73296.rc345308153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73296#discussion_r345309383
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_39_0.nix b/pkgs/development/compilers/rust/1_39_0.nix
> @@ -1,3 +1,8 @@
> +# After updating check ...
> +# 1. if rustc can produce rust binaries on x86_64-linux, aarch64-linux and x86_64-darwin:
> +#    i.e. nix build -f . fd or @GrahamcOfBorg build fd on github
> +# 2. if our LLVM version matches with rust upstream
> +# 3. if firefox or thunderbird still build on x86_64-linux

Yes. Because this is a channel blocker. A way to fix it in that case is to to pin rust to an older version for firefox. However breaking firefox in unstable is undesired.
