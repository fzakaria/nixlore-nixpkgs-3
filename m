From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override fontconfig
Date: Wed, 05 Nov 2014 14:55:42 +0000
Message-ID: <1827.c61818679@nixpkgs.nixlore.dev>
In-Reply-To: <1827@nixpkgs.nixlore.dev>
References: <1827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1827#issuecomment-61818679
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fine now in staging. The following are loaded after the defaults:
- system-wide `/etc/fonts/{fontconfig.configVersion}/conf.d/*` (you can add files in there by `environment.etc.fonts...`);
- per-user XDG path `~/.config/fontconfig/conf.d/`.
