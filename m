From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 16:14:57 +0000
Message-ID: <12668.c176841292@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176841292
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Yes, sorry for messing up terms.

Hm, I see no reason to use `/var/cache/fontconfig` (which would require start-up scripts for creating the directory and calling `fc-cache` while system fonts cannot actually change on NixOS) when we can actually build the whole thing in Nix store on rebuild. It would be similar anyway -- we should get the same results.
