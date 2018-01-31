From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 31 Jan 2018 03:16:59 +0000
Message-ID: <30284.rc164944511@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc150823831@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc150823831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r164944511
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,28 +35,56 @@ let
> [...]
>      #                                                                             #
>      ############### ↑ Nix hook for sourcing /etc/fish/config.fish ↑ ###############
>    '';
>  
> +
> +  nixEnvironmentSetupScriptPrefix = "@NIX_STORE@/../var/nix/profiles/default/etc/profile.d";
> +  selectPosixPreInitScript = if hostPlatform.isDarwin then ''
> +    # anchor for indentation


> That’s brittle. Why not writeText and source?

You mean specifically the indentation hack? Because it works, the stakes are low (the whitespace here won't break anything), and it seems good to avoid sourcing additional files during shell startup if possible. It's also more readable.

I can let that go, though.
