From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: setuid wrappers don't work
Date: Sun, 10 Dec 2017 10:00:31 +0000
Message-ID: <32536.c350537173@nixpkgs.nixlore.dev>
In-Reply-To: <32536@nixpkgs.nixlore.dev>
References: <32536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32536#issuecomment-350537173
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the problem here is that setuid wrappers (`/run/wrappers`) don't work inside chrootenv. `ping` uses raw socket (`SOCK_RAW`) which requires root (or root setuid).
