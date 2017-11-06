From: "cbarrett" <cbarrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Mon, 06 Nov 2017 15:07:09 +0000
Message-ID: <30284.rc149103074@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc148988327@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc148988327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r149103074
X-GitHub-Login: cbarrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,28 +35,60 @@ let
> [...]
>      ############### ↑ Nix hook for sourcing /etc/fish/config.fish ↑ ###############
>    '';
>  
> +
> +  nixEnvironmentSetupScriptPrefix = "@NIX_STORE@/../var/nix/profiles/default/etc/profile.d";
> +  selectPosixPreInitScript = if hostPlatform.isDarwin then ''
> +    # anchor for indentation
> +        # Use `set -U nix_on_darwin_no_daemon` to tell Fish to use the single-user mode script instead

If that's how it happens normally that's fine—I just wanted to make sure it was the normal place to do it. The only other option I was thinking was reading from /etc/nix/nix.conf but I don't think that actually has info about whether or not a daemon is used.
