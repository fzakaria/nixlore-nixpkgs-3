From: "evax" <evax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB WWAN network-manager connection fails to start
Date: Thu, 31 Oct 2019 11:24:21 +0000
Message-ID: <72330.c548324947@nixpkgs.nixlore.dev>
In-Reply-To: <72330@nixpkgs.nixlore.dev>
References: <72330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72330#issuecomment-548324947
X-GitHub-Login: evax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stracting the NetworkManager process:
```
stat("/dev/ppp", {st_mode=S_IFCHR|0600, st_rdev=makedev(0x6c, 0), ...}) = 0
access("/nix/store/kwzfflbp2idaa9g94h86i3al6fkkvi92-network-manager-1.18.4/sbin/pppd", X_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/kwzfflbp2idaa9g94h86i3al6fkkvi92-network-manager-1.18.4/bin/pppd", X_OK) = -1 ENOENT (No such file or directory)
access("/usr/local/sbin/pppd", X_OK)    = -1 ENOENT (No such file or directory)
access("/sbin/pppd", X_OK)              = -1 ENOENT (No such file or directory)
access("/usr/sbin/pppd", X_OK)          = -1 ENOENT (No such file or directory)
access("/usr/local/bin/pppd", X_OK)     = -1 ENOENT (No such file or directory)
access("/bin/pppd", X_OK)               = -1 ENOENT (No such file or directory)
access("/usr/bin/pppd", X_OK)           = -1 ENOENT (No such file or directory)
```

So I think I have an easy workaround putting pppd in one of the well known locations, but still something is wrong with the build.
