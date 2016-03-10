From: "wandernauta" <wandernauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use HTTPS for all URLs
Date: Thu, 10 Mar 2016 23:58:12 +0000
Message-ID: <13809.c195107859@nixpkgs.nixlore.dev>
In-Reply-To: <13809@nixpkgs.nixlore.dev>
References: <13809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13809#issuecomment-195107859
X-GitHub-Login: wandernauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that for a lot of packages, HTTP is used because HTTPS just doesn't work (no cert, no valid cert, etc). I've made a [list of URLs in nixpkgs that are currently hardcoded to use HTTP but also work verbatim over HTTPS](https://gist.github.com/wandernauta/f5c87ddda2b702cc56e0), by sending a HEAD request to each and seeing if a 200 OK pops out. It doesn't take redirects, mirrors, etc into account, but it might be a useful place to start if someone wants to put some time into this.
