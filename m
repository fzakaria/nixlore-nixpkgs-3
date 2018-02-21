From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mplayer no pulseaudio support available
Date: Wed, 21 Feb 2018 15:06:57 +0000
Message-ID: <35258.c367356115@nixpkgs.nixlore.dev>
In-Reply-To: <35258@nixpkgs.nixlore.dev>
References: <35258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35258#issuecomment-367356115
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at the package definition
```
  mplayer = callPackage ../applications/video/mplayer ({
    pulseSupport = config.pulseaudio or false;
    libdvdnav = libdvdnav_4_2_1;
  } // (config.mplayer or {}));
```
I would have thought just setting pulseaudio = true in the config would be enough?
