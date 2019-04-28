From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix lua53Packages.lua
Date: Sun, 28 Apr 2019 07:47:40 +0000
Message-ID: <60340.c487354509@nixpkgs.nixlore.dev>
In-Reply-To: <60340@nixpkgs.nixlore.dev>
References: <60340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60340#issuecomment-487354509
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never use lua5XPackages and in fact I wonder if they shouldn't be removed since when overriding lua or python from overlays, they are not updated and need to be "re-set" via for instance : `  python3Packages = python3.pkgs;`. They don't bring anything to the table.
I like the idea of chaining override/overrideAttrs but I don't know enough of the details to know when it can break.
Anyway I'll merge this to prevent further problems.
