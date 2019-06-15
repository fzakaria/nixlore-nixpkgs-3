From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Sat, 15 Jun 2019 23:37:55 +0000
Message-ID: <57608.rc294062527@nixpkgs.nixlore.dev>
In-Reply-To: <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev> <57608.patch.7620da094f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#discussion_r294062527
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -1,148 +1,151 @@
> [...]
> -    ++ opt (!stdenv.isDarwin && nfsSupport) libnfs
> -    ++ opt (!stdenv.isDarwin && smbSupport) samba;
> +      # Disable platform specific features if needed
> +      # using libmad to decode mp3 files on darwin is causing a segfault -- there
> +      # is probably a solution, but I'm disabling it for now
> +      platformMask = lib.optionals stdenv.isDarwin [ "mad" "pulse" "jack" "nfs" "smb" ]
> +                  ++ lib.optionals (!stdenv.isLinux) [ "alsa" "systemd" ];
> +      features_ = lib.subtractLists platformMask fl;

I'd suggest that an error is raised when trying to add an unsupported feature, it would be better than silently ignoring it IMO
