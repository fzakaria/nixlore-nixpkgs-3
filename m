From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Sun, 07 Jun 2020 18:01:17 +0000
Message-ID: <56988.c640256371@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-640256371
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Assuming you're using SDDM). @pasqui23 I'd try setting `SessionCommand` in the wayland section of sddm:
https://github.com/NixOS/nixpkgs/blob/148bf83ceeaabf862cb83cf1e988bc8761a054a4/nixos/modules/services/x11/display-managers/sddm.nix#L60-L63

This is done in X11 section:
https://github.com/NixOS/nixpkgs/blob/148bf83ceeaabf862cb83cf1e988bc8761a054a4/nixos/modules/services/x11/display-managers/sddm.nix#L53
