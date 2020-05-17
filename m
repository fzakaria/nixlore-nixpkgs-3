From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/open-with: init
Date: Sun, 17 May 2020 16:48:04 +0000
Message-ID: <88025.c629827075@nixpkgs.nixlore.dev>
In-Reply-To: <88025@nixpkgs.nixlore.dev>
References: <88025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88025#issuecomment-629827075
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this code isn't functional, there is probably not a lot of point in talking about the format of this option but briefly- you can either mention a package (and a single `.desktop` file is set as the default) or explicitly specify a `.desktop` file. Multiple entries could be specified in a list optionally. 

Example:

```

	example = { 
		"application/pdf" = [ pkgs.zathura "${pkgs.evince}/share/applications/org.gnome.Evince.desktop" ];
		"inode/directory" = [ "${pkgs.spaceFM}/share/applications/spacefm.desktop" pkgs.ranger pkgs.vifm ];
		"video/mp4" = pkgs.vlc;
	} ; 
```
