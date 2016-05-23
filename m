From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: Add default icon theme
Date: Mon, 23 May 2016 08:26:14 +0000
Message-ID: <15257.c220917221@nixpkgs.nixlore.dev>
In-Reply-To: <15257@nixpkgs.nixlore.dev>
References: <15257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15257#issuecomment-220917221
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz I've tried, but looks like it's not worth it in this case:
- `genericBuild` is used twice there, separately for main program and for plugins. With `wrapGAppsHook` it takes some effort to prevent doubly-wrapping `audacious` executable.
- Adding `gtk3` share to `XDG_DATA_DIRS` also requires some hacking around the hook (but may be it isn't needed anymore, because I think after introducing multiple outputs `gtk3` refers to a wrong thing)
