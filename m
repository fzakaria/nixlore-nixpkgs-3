From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant_gui, icons have wrong size
Date: Sat, 29 Apr 2017 11:03:25 +0000
Message-ID: <25320.c298162264@nixpkgs.nixlore.dev>
In-Reply-To: <25320@nixpkgs.nixlore.dev>
References: <25320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25320#issuecomment-298162264
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into it, the problem seems to be with the [``remove_inkscape.patch``](https://github.com/NixOS/nixpkgs/blob/7e4c7d6af04481a13de09939b6ad11103668d79b/pkgs/os-specific/linux/wpa_supplicant/remove_inkscape.patch).

The patch uses the imagemagick option ``-size`` but it should use the option ``-resize`` instead.
