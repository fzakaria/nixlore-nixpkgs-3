From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: include dylibs for darwin build
Date: Thu, 13 Apr 2017 22:35:33 +0000
Message-ID: <24637.c294039162@nixpkgs.nixlore.dev>
In-Reply-To: <24637@nixpkgs.nixlore.dev>
References: <24637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24637#issuecomment-294039162
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The *.dylib changes are definitely good! All of the install_name_tool makes me nervous though because it doesn't seem like gcc should be needing it. There are still lots of times with go packages that this same kind of cycle-avoidance needs to be done. I start to wonder if something is off with our linker/compiler system that the Linux stdenv doesn't have. I probably shouldn't be complaining because I was the one that originally put the ```darwin.usr-include``` in here which is super ugly but I still can't find a way around it.
