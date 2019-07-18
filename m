From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Thu, 18 Jul 2019 17:39:58 +0000
Message-ID: <60436.c512916203@nixpkgs.nixlore.dev>
In-Reply-To: <60436@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#issuecomment-512916203
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your concern but I am not sure how to improve the example. 

Credentials is relative path to dataDir https://tiddlywiki.com/#WebServer%20Parameter%3A%20credentials that is why in test on `configured` machine module can navigate from `/var/lib/tiddlywiki` to `/var/lib/wikiusers.csv/` using `../wikiusers.csv` credentials parameter.

The credentials parameter is not mandatory and admin can configure auth using either csv file or username/password https://tiddlywiki.com/#WebServer%20Parameter%3A%20username
