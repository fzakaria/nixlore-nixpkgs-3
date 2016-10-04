From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: fix pyopenssl version
Date: Tue, 04 Oct 2016 22:40:29 +0000
Message-ID: <19218.rc81869432@nixpkgs.nixlore.dev>
In-Reply-To: <19218.rc81845141@nixpkgs.nixlore.dev>
References: <19218@nixpkgs.nixlore.dev> <19218.rc81845141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19218#discussion_r81869432
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/searx.patch b/pkgs/development/python-modules/searx.patch
> @@ -16,7 +16,8 @@ index 0d2f61b..46481b3 100644
>   pyasn1-modules==0.0.8

I don’t want to lose semantic versioning. If a major version changes normally the API isn’t interoperable any more and since this is python, we don’t know until it crashes sometime at runtime. Even more, since most users have a lot of search engine plugins turned off by default, it might crash anytime for anyone.
