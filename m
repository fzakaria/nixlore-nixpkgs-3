From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Fri, 19 Jun 2020 12:56:51 +0000
Message-ID: <85613.rc442824551@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc436957986@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc436957986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r442824551
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +  pluginDependencies = with pkgs; {
> +    _task = [ pgrep ];
> +    unpack = [ unzip unrar ];
> +    rss = [ curl ];
> +    mediainfo = [ mediainfo ];
> +    spectrogram = [ sox ];
> +    screenshots = [ ffmpeg ];
> +  };

Actually, when I was testing this it also requires some additional python libraries that are not in NixOS. Maybe we should just skip this plugin?
