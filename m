From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Sat, 18 Oct 2014 14:46:04 +0000
Message-ID: <4410.c59616610@nixpkgs.nixlore.dev>
In-Reply-To: <4410@nixpkgs.nixlore.dev>
References: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410#issuecomment-59616610
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated:
- Added default fontbhttf, because it's less than 1mb. It does not cover all unicode though, e.g. the square root in gnome-calculator is not shown. Not sure if we should pick a bigger font instead, like dejavu-fonts which is 6mb.
- Order of conf.d is now first $fontconfig, then /etc/fonts/2.11, then user xdg fontconfig/conf.d
- First cachedir is now user xdg fontconfig, removed ~/.fontconfig. Retained /var/cache/fontconfig for non-nixos
- Added user xdg fonts for &lt;dir&gt; before $fontDirectories, removed ~/.fonts

Question: instead of using 2.11 as version, should we instead use the fontconfig version used for the cache? For 2.11 is 4, while for 2.10 is 3. I'm not sure the cache versioning follows the config versioning.
