From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: `steamlink`
Date: Sat, 16 May 2020 19:39:18 +0000
Message-ID: <77026.c629696318@nixpkgs.nixlore.dev>
In-Reply-To: <77026@nixpkgs.nixlore.dev>
References: <77026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77026#issuecomment-629696318
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The steamlink package from the Raspbian repos contains an updater script that downloads a tarball from the link in:
http://media.steampowered.com/steamlink/rpi/public_build.txt
and extracts it to .local/share/SteamLink.

I fixed all of the dependency errors in a local nixpkgs repo but could never get it to run without crashing immediately.
The repo is gone now though, because I accidentally wiped my microSD.
You can take a look at [my nixpkgs fork](https://github.com/smgb66/nixpkgs) for an older version of the commits.

And I also think I got the libstdc++ libraries from stdenv.cc.cc, since the libstdc++ package has version 5 and steamlink needs version 6.

Unfortunately, I won't have the time to get SteamLink running on NixOS because of other responsibilties. I hope someone else can get around to though.
