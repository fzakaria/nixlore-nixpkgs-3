From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add normal theme support for slim and slimlock
Date: Wed, 05 Feb 2014 19:37:14 +0000
Message-ID: <1682.c34228520@nixpkgs.nixlore.dev>
In-Reply-To: <1682@nixpkgs.nixlore.dev>
References: <1682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1682#issuecomment-34228520
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we can't use such way with themes. Because slim works like:
it has a precompiled path, where does themes are stored and in config you can only name folder in this path. So no full paths are supported in slim.conf.
That's why we patch source and get configuration paths from environment. We change the path of the theme with $SLIM_THEMESDIR and get from there a 'default' them. (Because theme package is stored in /nix/store and it's folder is linked to default). Smth like this :(
