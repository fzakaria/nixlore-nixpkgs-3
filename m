From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoip: Install geolite database by default
Date: Fri, 17 Apr 2015 01:00:07 +0000
Message-ID: <7401.c93870839@nixpkgs.nixlore.dev>
In-Reply-To: <7401@nixpkgs.nixlore.dev>
References: <7401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7401#issuecomment-93870839
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently, this commit causes a couple of unnessecary rebuilds for programs, that depend on just the library.

Indeed. Packages that don't require a database really shouldn't (indirectly) depend on any. The GeoLite databases are quite large (50MiB) and change far more frequently than the library.

> The way around this would be to split the geoiplookup commands out from the library and have only them depend on the database. Would that be desirable?

I'm not sure I follow. I'd rather not split libraries and tools packaged upstream, if that's really what you mean...
