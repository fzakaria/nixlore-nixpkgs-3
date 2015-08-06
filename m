From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dell XPS 13 9333 touchpad doesn't work on kernel 3.18
Date: Thu, 06 Aug 2015 20:55:22 +0000
Message-ID: <9133.c128505014@nixpkgs.nixlore.dev>
In-Reply-To: <9133@nixpkgs.nixlore.dev>
References: <9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9133#issuecomment-128505014
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are a few of my crazy ideas. Tell me if I'm going to do something completely wrong.

Probably I should try 3.15, 3.16, 3.17 kernels? Lookin at pkgs/os-specific/linux/kernel it seems it is relatively easy to add them. Testing them will get me closer to understanding where touchpad became broken.

Another idea is to bisect linux kernel to find out what commit introduced a problem. Can I use fetch url to take kernel sources from local git repository? I don't have access to fast build machine and compiling on my laptop can take a while. I think I can reduce amount of code to be compiled by modifying common-config.nix.
