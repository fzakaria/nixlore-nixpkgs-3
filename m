From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netcat-openbsd: out of date
Date: Thu, 18 Jan 2018 13:43:54 +0000
Message-ID: <34002.c358649970@nixpkgs.nixlore.dev>
In-Reply-To: <34002@nixpkgs.nixlore.dev>
References: <34002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34002#issuecomment-358649970
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 
I was able to build and test it (ran a simple client and server as in the Debian bug) using nix-build, but somehow 

```
file `which nc`
``` 
continues to output
`/nix/store/a8bb5f1aqzbzvkrcmzhcildkwmaxmp50-netcat-openbsd-1.130/bin/nc`. 

after `nixos-rebuild switch`. 

It can thus be merged, but I'd like to know how I can make it a part of my system configuration. 

In my configuration I have:
```
masterpkgs = (import /home/coretemp/src/nixpkgs-directory-with-your-changes { config.allowUnfree = true; });
environment.systemPackages = [ pkgs.wget masterpkgs.netcat-openbsd ];
```
That is supposed to work, isn't it?
