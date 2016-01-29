From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig service: disable when xserver is disabled too
Date: Fri, 29 Jan 2016 16:15:30 +0000
Message-ID: <12672.c176841431@nixpkgs.nixlore.dev>
In-Reply-To: <12672@nixpkgs.nixlore.dev>
References: <12672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12672#issuecomment-176841431
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1, as this ignores the possibility of X11 forwarding. You can set `environment.noXlibs = true` to disable fontconfig as well. (That option is set by `modules/profiles/minimal.nix` BTW, which you probably want if you want a small system closure.)
