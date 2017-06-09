From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc fails to start
Date: Fri, 09 Jun 2017 21:47:40 +0000
Message-ID: <26494.c307507569@nixpkgs.nixlore.dev>
In-Reply-To: <26494@nixpkgs.nixlore.dev>
References: <26494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26494#issuecomment-307507569
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 users.extraUsers.root = { # or whatever user you use for lxc
   subUidRanges = [ { startUid = 100000; count = 65536; } ];
   subGidRanges = [ { startGid = 100000; count = 65536; } ];
 };
virtualisation.lxc = {
  enable = true;
  lxcfs.enable = true; # this will also start cgmanager
  defaultConfig = ``
     # ...
     lxc.include = ${pkgs.lxcfs}/share/lxc/config/common.conf.d/00-lxcfs.conf
     lxc.include = ${pkgs.lxc}/share/lxc/config/userns.conf
  ``;
};

```
