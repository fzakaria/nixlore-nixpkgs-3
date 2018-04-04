From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages are not overridable when used in a module
Date: Wed, 04 Apr 2018 12:16:18 +0000
Message-ID: <38345.c378579317@nixpkgs.nixlore.dev>
In-Reply-To: <38345@nixpkgs.nixlore.dev>
References: <38345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38345#issuecomment-378579317
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot to mention that. My full testing code is:
```
  boot.supportedFilesystems = [ "zfs" ];
  #boot.extraModulePackages = [ pkgs.linuxPackages.zfsUnstable ];
  boot.zfs.enableUnstable = true;
  networking.hostId = "a8c04db2";
```
