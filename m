From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc: 1.9.20150430 -> 2.0.20161216
Date: Thu, 02 Mar 2017 13:00:56 +0000
Message-ID: <23367.c283647358@nixpkgs.nixlore.dev>
In-Reply-To: <23367@nixpkgs.nixlore.dev>
References: <23367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23367#issuecomment-283647358
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens some of the `*coin` expect the old API and so are broken by this update, with errors like 

> net.cpp:1056:74: error: too few arguments to function 'UPNPDev* upnpDiscover(int, const char*, const char*, int, int, unsigned char, int*)'
In file included from net.cpp:28:0:
/nix/store/00xp62amp49x5ypigbpamzqm90jz6707-miniupnpc-2.0.20161216/include/miniupnpc/miniupnpc.h:62:1: note: declared here
 upnpDiscover(int delay, const char * multicastif,

https://hydra.nixos.org/build/49668169/nixlog/1/raw

If it can't be fixed by updating the failing packages, perhaps we could add a `miniupnpc-1` package.
