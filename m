From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to override footprint, symbol and 3d model locations
Date: Sat, 18 Apr 2020 19:38:25 +0000
Message-ID: <85456.c615933377@nixpkgs.nixlore.dev>
In-Reply-To: <85456@nixpkgs.nixlore.dev>
References: <85456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85456#issuecomment-615933377
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another comment: the whole kicad expression is really tough to override. For instance, changing `src` does nothing since it's set to `base`. But `base` is in a let expression so can't be changed.

So it seems like the easiest way to use a git version or local path for src is to copy the whole expression, edit it to use the local repo, and then call that build expression.
