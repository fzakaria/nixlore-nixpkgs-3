From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Multi-Layered Docker Images
Date: Fri, 28 Sep 2018 14:16:50 +0000
Message-ID: <47411.c425449878@nixpkgs.nixlore.dev>
In-Reply-To: <47411@nixpkgs.nixlore.dev>
References: <47411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47411#issuecomment-425449878
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did run into this issue building images based on nodejs with ~800 packages in one image.

I tried building images with large numbers of dependencies like quassel-webserver and azure-cli. Not 800, but a large number none the less.

I found that base layers were well selected: glibc, nodejs, ncurses, etc. I think if you want greater control on what layers are  created, buildImage is for you.
