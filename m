From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero can't open pdf/open links
Date: Thu, 01 Nov 2018 20:32:31 +0000
Message-ID: <48814.c435177082@nixpkgs.nixlore.dev>
In-Reply-To: <48814@nixpkgs.nixlore.dev>
References: <48814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48814#issuecomment-435177082
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iimog yeah, I thought which packages to add, but I'm not entirely sure how to proceed here.

@teto I had a look into the history of the derivation and it seems as this decision was taken intentionally to work around the excessive `/usr/bin` usage. There are several examples of package types (such as `electron` applications) that are fairly hard to build from source, maybe `zotero` is a similar case. In the long term I guess that this is the best solution (and also avoids FHS hackery), but I'm not sure when I have sufficient time to look into the source and package build (given that it seems to be quite an effort). If you want to do this, feel free, otherwise I'd try to reserve some time to give it a try :)
