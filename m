From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPlugins.pvr-hts: init at 2.1.18
Date: Tue, 01 Dec 2015 22:10:39 +0000
Message-ID: <11369.c161111389@nixpkgs.nixlore.dev>
In-Reply-To: <11369@nixpkgs.nixlore.dev>
References: <11369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11369#issuecomment-161111389
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that I already tried, but kodi tries to load the plugin .so file from the unwrapped kodi path (see relevant strace fragment from before creating the symlink):

```
[pid  4859] stat("/nix/store/050bds9qi4y1qjfv6qp5i7yks242j8lg-kodi-15.2/share/kodi/addons/pvr.hts/pvr.hts.so", 0x7f1355279770) = -1 ENOENT (No such file or directory)
[pid  4859] stat("/nix/store/85hzfwiynzcavy3awkay0bg2cl3g25dn-kodi-15.2/lib/kodi/addons/pvr.hts/pvr.hts.so", 0x7f1355279770) = -1 ENOENT (No such file or directory)
```

So I see little gain in wrapping lib for now, unless we find a way to fix this. I was wondering where did you find about KODI_HOME, I can't seem to find any description and whether not using it for 'lib' is intentional or not.
