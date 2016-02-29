From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Mon, 29 Feb 2016 16:42:00 +0000
Message-ID: <9644.c190282011@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-190282011
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a bug report @ KDE: https://bugs.kde.org/show_bug.cgi?id=359932 after reproducing the issue on archlinux.
My analysis with KCacheGrind seems to indicate that the application spends a lot (66%) of time in libfreetype.so, but it is unclear who calls these functions and why.
