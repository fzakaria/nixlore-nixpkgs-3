From: "jelmer" <jelmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace Bazaar with Breezy
Date: Fri, 17 Apr 2020 13:18:39 +0000
Message-ID: <80740.c615239362@nixpkgs.nixlore.dev>
In-Reply-To: <80740@nixpkgs.nixlore.dev>
References: <80740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80740#issuecomment-615239362
X-GitHub-Login: jelmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, Breezy (and former Bazaar) upstream here.

The launchpad support that uses launchpadlib also existed in Bazaar, albeit using the Python 2 versions of the same libraries. I'm a bit surprised to see that it increases the size of things so much.

The launchpadlib dependency is only necessary for extra integration with Launchpad, i.e. the lp: URLs; it may make sense to disable it by default. 

I tried to reproduce the issue in https://github.com/NixOS/nixpkgs/issues/80740#issuecomment-592429598, but I'm having trouble doing so with the current 3.1 and 3.0 branches of Breezy on Debian with both Python 3.7 and Python 3.8.
