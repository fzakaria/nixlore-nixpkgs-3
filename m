From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Fri, 14 Oct 2016 14:57:34 +0000
Message-ID: <19081.c253824741@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-253824741
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @fpletz the list of global updates in this PR is nearly finished. :beers:

Maybe someone wants to help out with the remaining issues..
- at-spi2 needs a module update. I'm not sure it was working before. But https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-252007788 probably has all needed information
- gstreamer is a development version. We should either drop the update or wait for a release. Thoughts?
- gcab should just be merged. @fpletz we missed that somehow
- gtop should just be merged.
- cogl should be merged as is. In #18846 @lethalman requested the wayland support to be optional. But since everything else supports wayland unconditionally this is really a seperate issue imo.
- vte: i drop support for vte-ng in this pr. @cstrahan can you look into this, maybe it should just be a seperate expression..?

Commit "xserverArgs fuckup" is a blocker. We have to come up with a solution for the problem. I think what our xserver module does is just wrong for multi-user systems and calls for a breaking change. But we can probably also keep the broken behavior and make it a non-breaking change with mkDefault and so on..... This certainly needs feedback. Also note that this PR uses wayland for gdm although the module system suggests it uses X. We can probably use X for gdm but I see little value.
