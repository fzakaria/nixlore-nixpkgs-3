From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: wrap mysqld with --basedir
Date: Fri, 20 May 2016 12:26:03 +0000
Message-ID: <15421.c220592142@nixpkgs.nixlore.dev>
In-Reply-To: <15421@nixpkgs.nixlore.dev>
References: <15421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15421#issuecomment-220592142
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I haven't been following this whole thing, but FWIW I disagree with the idea that there's no point in splitting outputs that have mutual references. Of course they would both always have to be present, but they wouldn't both have to be, say, included in user environments, processed as buildInputs, etc. Obviously we'd need to extend nix to support the cycle, but I don't think it would be pointless to do so.
