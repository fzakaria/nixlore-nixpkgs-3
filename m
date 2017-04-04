From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Tue, 04 Apr 2017 00:15:11 +0000
Message-ID: <24314.c291335740@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-291335740
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, folks! I made some additional changes. The most important is the first, imo, but here they are

1. Fish on NixOS now finishes sourcing the NixOS environment *before* going on to source fish snippets (e.g., ~/.config/fish/conf.d/*). Previously, on NixOS 17.03 and newer, if you sourced Oh-My-Fish from such a snippet, your shell (and possibly login manager) was likely to break. I got some [help](https://github.com/fish-shell/fish-shell/issues/3918#issuecomment-289691572) on figuring out how to do this from some ‘swimmers’, particularly @faho. This required modifying the fish package as well as the module.

2. I added more support for vendor-provided fish scripts. Previously we had some support for incorporating vendor completions, but none for vendor configuration snippets or vendor functions. I added support for the latter two as options and converted the former to an option as well.

3. I added fish hooks to a couple of tools that I use, namely fzf and direnv, to test and demonstrate item #2.

I would like to make the support for fish hooks a little more general/streamlined instead of just having packages that use them by copying their fish scripts to magic paths, but I'm not yet sure how.

I would also like to make something like a custom fish package that links in all the snippets, functions, and completions it wants so that we can take advantage of these features on non-NixOS. I have some ideas, but if you have any suggestions they would be much appreciated.

I've still got more cleaning up to do and I'm not yet sure that everything works perfectly right, but I would appreciate your feedback and thoughts.
