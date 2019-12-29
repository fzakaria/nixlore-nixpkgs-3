From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unknown group plugdev" errors from pkgs.libu2f-host
Date: Sun, 29 Dec 2019 15:24:46 +0000
Message-ID: <76482.c569515359@nixpkgs.nixlore.dev>
In-Reply-To: <76482@nixpkgs.nixlore.dev>
References: <76482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76482#issuecomment-569515359
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli most of the affected udev files already have `TAG+="uaccess"`; they just include the `plugdev` group for older Debian/Ubuntu distros. This is indeed obsolete method, so fix is indeed just a matter of removing this from the udev files.
