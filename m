From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 16:09:58 +0000
Message-ID: <12668.c176839722@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176839722
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, AFAIK, other distributions use /var/cache/fontconfig, which NixOS also used to use but for some reason no longer does. That seems a more appropriate location for cached data than the Nix store. (On my machines, that directory was last updated around Oct 2014, so I guess we lost that functionality around that time. Presumably this broke caching for display managers.) 

@abbradar I guess when you say "window manager" you mean "display manager"? Window managers should have a home directory.
