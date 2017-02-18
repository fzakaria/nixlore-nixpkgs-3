From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /tmp has wrong permissions on install
Date: Sat, 18 Feb 2017 23:09:54 +0000
Message-ID: <22413.c280882192@nixpkgs.nixlore.dev>
In-Reply-To: <22413@nixpkgs.nixlore.dev>
References: <22413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22413#issuecomment-280882192
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Occurs if the directory is already present but not a separate mount as well. Apparently `mkdir -p` with `-m`, as used in nixos-install.sh, does not set the permissions if the directory already exists. I suppose nixos-install.sh should create and then chmod the directory rather than using `mkdir -m`?
