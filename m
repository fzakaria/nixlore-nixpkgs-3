From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 13:03:40 +0000
Message-ID: <12668.c176744330@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176744330
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra as @vcunat said, window managers don't have any font cache now, so they are regenerating it each time leading to very long boot times for people with e.g. CJK fonts. See #12648. Also, even if this wasn't the case system-wide cache should be better anyway, because now each user has to re-generate it by himself from scratch. The cache should lift most of the burden, apart from profile-installed fonts.

@vcunat I'm not really sure, I've used [this man page](http://linux.die.net/man/1/fc-cache) for reference.

> Note that fc-cache must be executed once per architecture to generate font information customized for that architecture.
