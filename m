From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.maxminddb: Init at 1.5.0
Date: Sun, 17 Nov 2019 21:39:01 +0000
Message-ID: <73579.c554790207@nixpkgs.nixlore.dev>
In-Reply-To: <73579@nixpkgs.nixlore.dev>
References: <73579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73579#issuecomment-554790207
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse So what's needed is the Geoip 2 database somewhere (see also my #73578 PR for which I have a module ready). Then, (this is probably the most important part), enable the Geoip 2 plugin in Matomo. If you load the PHP module (`extension=${pkgs.phpPackages.maxminddb}/lib/php/extensions/maxminddb.so`), Matomo says something like this in the Geolocation config:

![image](https://user-images.githubusercontent.com/4971975/69014469-0956a980-098b-11ea-9587-13506303258f.png)
