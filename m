From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Thu, 05 Jun 2014 00:19:55 +0000
Message-ID: <2821.c45168389@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45168389
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai 

Right, it's an all-or-nothing deal, and you do need some extra coordination - if you have two modules that each define a user, you need to make sure they don't share the same`uid`/`gid`. Aside from a hashing scheme (as @rickynils pointed out), or some central unique id service, you kind of just have to accept that coordination overhead in order to reap the benefits.
