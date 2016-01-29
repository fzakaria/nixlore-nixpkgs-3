From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 13:53:07 +0000
Message-ID: <12668.c176763308@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176763308
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand the need for this. I mean, fontconfig generates cache files on the fly (e.g. in ~/.cache/fontconfig), and presumably only for fonts that are actually used rather than all fonts. If certain applications lack a font cache or rebuild it on every start, than there is something wrong there (maybe they need $HOME or $XDG_CACHE_HOME set?).

How much bigger would this make the system closure?
