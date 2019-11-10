From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Sun, 10 Nov 2019 12:18:09 +0000
Message-ID: <72480.rc344488622@nixpkgs.nixlore.dev>
In-Reply-To: <72480.rc344416707@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev> <72480.rc344416707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#discussion_r344488622
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -5,13 +5,22 @@
> [...]
>        inherit rustc cargo;
>      };
>  
> +    toRustTarget = nixTarget: {
> +        x86_64-pc-mingw32 = "x86_64-pc-windows-gnu";
> +      }.${nixTarget} or (
> +        let
> +          armMatch = builtins.match "armv7[al]-(.*)" nixTarget;

My fixes look extremely similar to yours. I also see they well predate mine. I am sorry, I wasn't aware of them.

Btw, I also agree with your suggestions. I can fix this PR. However, I can also retract this pull request so you can go ahead and create yours. Let me know which way you'd prefer.
