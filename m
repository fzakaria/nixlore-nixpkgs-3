From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: make all plugins optional
Date: Sun, 11 Oct 2020 22:07:12 +0000
Message-ID: <84433.rc502972004@nixpkgs.nixlore.dev>
In-Reply-To: <84433.rc403855449@nixpkgs.nixlore.dev>
References: <84433@nixpkgs.nixlore.dev> <84433.rc403855449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84433#discussion_r502972004
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -325,16 +318,75 @@ in {
>          '';
>        };
>  
> +      enableFortiSSL = mkOption {

I'm not so sure about these two comments.

 - I think doing these changes is fine if they're documented in the release notes.
 - Desktop Environments like plasma and gnome shell could add them (and even if they wouldn't, I think they kinda enumerate the available plugins installed)
