From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 25 Aug 2015 10:43:26 +0000
Message-ID: <287.c134552664@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-134552664
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First I want to make package composing work, as the gigabyte-sized texmf seems the largest problem. Now it's thousands of packages, separated runtime, docs and source files as tarballed upstream http://mirror.ctan.org/systems/texlive/tlnet/archive/.

I was considering whether to just reduce runtime deps (multiple outputs) or split properly like what you started. My last plan was to keep building the dependency-light stuff in one build and one output, and separate just a few individual heavy packages like xdvik or xetex. The texlive docs claim that many parts won't be straightforward to build separately...
