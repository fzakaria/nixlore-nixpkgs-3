From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox service: add support for vboxsf guest filesystem
Date: Sat, 29 Aug 2015 16:39:09 +0000
Message-ID: <9358.c136007993@nixpkgs.nixlore.dev>
In-Reply-To: <9358@nixpkgs.nixlore.dev>
References: <9358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9358#issuecomment-136007993
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for us with following options:

```
fileSystems."/run/secrets" = {
  device = "secrets";
  fsType = "vboxsf";
  options = "uid=0,gid=0";
};
```

You have to set options option, or there will be error, this is because we are forcing "defaults,relatime" options by default, which mount.vboxsf does not accept.
