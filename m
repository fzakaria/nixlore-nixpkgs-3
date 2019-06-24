From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zoneminder: fix some issues with database.createLocally option
Date: Mon, 24 Jun 2019 22:05:47 +0000
Message-ID: <63622.r253683089@nixpkgs.nixlore.dev>
In-Reply-To: <63622@nixpkgs.nixlore.dev>
References: <63622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63622#pullrequestreview-253683089
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To make it work you have to add a slash in line 260 to make it look like `location cache/ {`. Otherwise the config validator will complain.
Shouldn't break things, see: https://serverfault.com/questions/607615/using-trailing-slashes-in-nginx-configuration/607731#607731 and https://github.com/yandex/gixy/blob/master/docs/en/plugins/aliastraversal.md

Like I said, I don't have any use for this module either but it doesn't look more broken than before and the changes look very sensible&necessary. => Approve when slash is there.
