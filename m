From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 07 Nov 2017 01:15:09 +0000
Message-ID: <30284.rc149250571@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc148988327@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc148988327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r149250571
X-GitHub-Login: therealpxc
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

@rnhmjoj The issue is something which can occur if sourcing the Nix setup script happens redundantly or too late in shell initialization. It can be tricky to get right, but this PR uses the same logic as NixOS, which works by setting up the Nix environment before Fish uses any config.

@cbarrett there actually is some config that goes in /etc/nix/nix.conf that we might be able to use. I know `nix-build-users` is normally unset for single-user mode, for example.
