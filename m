From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: wrap mysqld with --basedir
Date: Fri, 20 May 2016 11:50:32 +0000
Message-ID: <15421.c220585869@nixpkgs.nixlore.dev>
In-Reply-To: <15421@nixpkgs.nixlore.dev>
References: <15421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15421#issuecomment-220585869
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. You'd have to ask @wkennington to be sure, but I think the ideal would be `DEFAULT_MYSQL_HOME` set to `$out`, but that causes a cyclic reference in the package definition (or it did when I tried that). The multiple outputs solution seems to work around that somehow just by reading it, though I'm not sure it should be able to (shouldn't `preConfigure` be part of the hash?).
