From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] font-manager: 0.7.3.1 -> 0.7.4.1
Date: Mon, 28 Jan 2019 16:48:39 +0000
Message-ID: <54272.c458208956@nixpkgs.nixlore.dev>
In-Reply-To: <54272@nixpkgs.nixlore.dev>
References: <54272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54272#issuecomment-458208956
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like meson build introduced this problem when font-manager is installed with file-roller:
> 
> ```
> collision between `/nix/store/nds8x5h7i4v08618hyzi9pmk0knmsm23-font-manager-0.7.4.1/share/applications/mimeinfo.cache' and `/nix/store/vmrdln2j9pwkxmv4yw5b3xi0h8lfa1s3-file-roller-3.28.1/share/applications/mimeinfo.cache'
> ```
> I suspect [this](https://github.com/FontManager/master/blob/master/meson_post_install.py) file is why it doesn't happen with `make`.

Yeah I think that's a known issue. We probably need a setup hook to remove these `mimeinfo.cache`.
