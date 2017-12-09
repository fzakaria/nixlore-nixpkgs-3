From: "mattywillo" <mattywillo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy is broken
Date: Sat, 09 Dec 2017 15:39:01 +0000
Message-ID: <32234.c350478952@nixpkgs.nixlore.dev>
In-Reply-To: <32234@nixpkgs.nixlore.dev>
References: <32234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32234#issuecomment-350478952
X-GitHub-Login: mattywillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modifying the extensions to use buildPythonPackage seems to work fine with @andir's patch, I've tested mopidy-spotify and mopidy-soundcloud. 

I'm experiencing a new separate issue where a gstreamer decoder for mp3 cannot be found, so I cannot play soundcloud or local files, but mopidy-soundcloud is still loaded, and mopidy-spotify works fine.

I don't know if using buildPythonPackage is the most idiomatic solution, but it does work to get the service up and running and it makes sense to me.
