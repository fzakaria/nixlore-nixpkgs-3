From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build libgda on darwin due to itstool error
Date: Tue, 19 Nov 2019 18:58:09 +0000
Message-ID: <73762.c555656192@nixpkgs.nixlore.dev>
In-Reply-To: <73762@nixpkgs.nixlore.dev>
References: <73762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73762#issuecomment-555656192
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears we're using `python.withPackages` which is a wrapped python as a shebang, and that's not allowed on darwin so it interprets it as bash :frowning: 

@FRidh We'd have to revert https://github.com/NixOS/nixpkgs/commit/8d926467be6438fd88b19b38389ad1fdfc472f4d.
