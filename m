From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 18 Oct 2019 10:20:04 +0000
Message-ID: <71221.c543655706@nixpkgs.nixlore.dev>
In-Reply-To: <71221@nixpkgs.nixlore.dev>
References: <71221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71221#issuecomment-543655706
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hedning gtk3 keeps timing out causing the majority of newly failing builds

Bisected it to libsass ugrade: e4b4ff8099685dea7e82ae6ccd3899337a121632. Pretty sure it's this https://github.com/sass/libsass/issues/3006, as the timed out logs doesn't contain `Generating Adwaita with a custom command`, while good builds do. I guess there's two options:
- revert `libsass` upgrade
- temporarily disable custom genaration of themes in `gtk3` (they're shipped in the tarball by default)
