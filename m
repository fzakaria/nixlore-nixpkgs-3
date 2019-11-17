From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python37Packages.py3status: Fix prefetch replacements
Date: Sun, 17 Nov 2019 06:48:09 +0000
Message-ID: <62645.c554718436@nixpkgs.nixlore.dev>
In-Reply-To: <62645@nixpkgs.nixlore.dev>
References: <62645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62645#issuecomment-554718436
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately makeWrapper doesn't compose with python packages, as someone else can import the package, and now the package is still calling out to `/usr/bin/whoami` and what not.

The previous inline patching is considered best practice, the package probably just needs to be updated as it has new paths which need to be patched
