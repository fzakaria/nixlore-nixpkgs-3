From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: fix cross make-fonts-cache & make-fonts-config
Date: Fri, 07 Dec 2018 12:01:04 +0000
Message-ID: <51601.c445212104@nixpkgs.nixlore.dev>
In-Reply-To: <51601@nixpkgs.nixlore.dev>
References: <51601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51601#issuecomment-445212104
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I had to revert this again: 4f87d7e733ae001ed45329b1cda569117f81c9e6
Using buildPackages make this function ignoring its fontconfig argument, which defeats the point of the function. This needs a different solution.
