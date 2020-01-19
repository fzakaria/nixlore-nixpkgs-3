From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Sun, 19 Jan 2020 22:14:40 +0000
Message-ID: <77853.rc368327225@nixpkgs.nixlore.dev>
In-Reply-To: <77853.rc367802205@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev> <77853.rc367802205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#discussion_r368327225
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -23,17 +23,14 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    systemd.services.spotifyd = {
> +    systemd.user.services.spotifyd = {

oh I didn't know systemd somehow merges config options from multiple service definitions? maybe I'm confused on how that works.
