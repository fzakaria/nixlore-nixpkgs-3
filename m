From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin_x11 crashes when switching virtual desktop
Date: Wed, 15 May 2019 08:22:56 +0000
Message-ID: <60312.c492556928@nixpkgs.nixlore.dev>
In-Reply-To: <60312@nixpkgs.nixlore.dev>
References: <60312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60312#issuecomment-492556928
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AOT compilation requires changes to each source package, so while it is definitely preferable to have that, it still doesn't change the fact that we need to handle this case as well.

The other option is to use ```QML_DISABLE_DISK_CACHE=1``` - if somebody has the energy to do some benchmarking, that would be great!

I'm with @jluttine on this being an upstream issue, but I don't think it is perceived as a problem as such - based on what I could find, the Qt project tells people to either disable the cache completely or just delete the cached files.
