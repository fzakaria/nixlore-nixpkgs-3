From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Tue, 02 Jun 2020 11:46:32 +0000
Message-ID: <88012.rc433814723@nixpkgs.nixlore.dev>
In-Reply-To: <88012.rc433393135@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.rc433393135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r433814723
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    export MOZ_NOSPAM=1
> +    export HOME=$PWD # Needed by ccache
> +
> +    cp $src/doc/mozconfig.example $MOZCONFIG
> +    # Need to modify it
> +    chmod 644 $MOZCONFIG
> +
> +    substituteInPlace $MOZCONFIG

Oh, I didn't know this had an importance here
