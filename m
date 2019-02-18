From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Mon, 18 Feb 2019 09:54:54 +0000
Message-ID: <46529.c464664142@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-464664142
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, works like this in the config:
```
"/mnt" = {
  device = ".host:/";
  fsType = "fuse./run/current-system/sw/bin/vmhgfs-fuse";
  options = ["umask=22" "uid=1000" "gid=1000" "allow_other" "defaults" "auto_unmount"];
};
```

Thanks!
