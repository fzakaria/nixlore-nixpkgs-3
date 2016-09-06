From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: Increase startup timeout
Date: Tue, 06 Sep 2016 23:14:45 +0000
Message-ID: <18377.c245125293@nixpkgs.nixlore.dev>
In-Reply-To: <18377@nixpkgs.nixlore.dev>
References: <18377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18377#issuecomment-245125293
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You identified https://github.com/NixOS/nixpkgs/commit/509733a34393b5cb15dbb04ed597e069e08d345a to be the root of the container failures.
I suspect the `ln -s /proc/mounts /etc/mtab` causes trouble
