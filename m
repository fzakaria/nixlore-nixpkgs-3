From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 22 Jun 2020 05:59:21 +0000
Message-ID: <88767.c647299868@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-647299868
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to add my quick experience trying out this branch. My use case is experimenting with getting a better tablet experience on a Microsoft Surface Go 2, on which I currently run Sway.

Apart from some things @worldofpeace has pointed out (needing `gnome-session` in `PATH`, `feedbackd` not downloading), I needed to add `hardware.opengl.enable = mkDefault true;` to my system configuration - I copied it from Sway's NixOS module and put it in the `phosh-ui` module.

I just launched `phosh` from the command-line; is there a better/intended way to use this module that would have `hardware.opengl.enabled` already enabled (eg. using a display manager or GNOME in some way)?
