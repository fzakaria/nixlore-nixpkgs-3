From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Fri, 28 Feb 2020 17:52:40 +0000
Message-ID: <80402.c592649127@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-592649127
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working to have proper cold reading of appimage offset and type instead rely on some p7zip magic to detect sub-filesystem. Basically, the offset we need is after elf (at time i write a few lines [Makefile  tool](https://gist.github.com/bignaux/5387f919d75dc4d6e4acfa3f8821262e) that build appimage without all their ugly stuff appimagekit) , see appimage creator gist of the simple calculation https://gist.github.com/probonopd/a490ba3401b5ef7b881d5e603fa20c93
