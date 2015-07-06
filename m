From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: build with Xft
Date: Mon, 06 Jul 2015 11:17:34 +0000
Message-ID: <8418.c118822562@nixpkgs.nixlore.dev>
In-Reply-To: <8418@nixpkgs.nixlore.dev>
References: <8418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8418#issuecomment-118822562
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer Well, basically, dmenu uses the core X fonts protocol known by weird font description strings no one sane can read, like `-misc-fixed-medium-r-semicondensed--13-120-75-75-c-60-iso8859-1`. This is an old protocol (I’d even call it obsolete) and all the modern clients use Xft, which not only supports FreeType, but also uses fontconfig for configuration.

I can’t imagine why would anyone want _not_ to use Xft.
