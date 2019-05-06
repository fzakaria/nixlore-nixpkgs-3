From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe vboxsf breaks boot
Date: Mon, 06 May 2019 01:46:03 +0000
Message-ID: <58127.c489482550@nixpkgs.nixlore.dev>
In-Reply-To: <58127@nixpkgs.nixlore.dev>
References: <58127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58127#issuecomment-489482550
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ambrop72, it turns out I was missing the "nofail" option.

```
  fileSystems."/shared" = {
    fsType = "vboxsf";
    device = "shared";
    options = [ "rw" "nofail" ];
  };
```

Now it'll at least boot, but then fail to mount my /shared folder.
