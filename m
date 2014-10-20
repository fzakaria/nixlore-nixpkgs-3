From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.tmpSize option to adjust tmpfs size at /tmp
Date: Mon, 20 Oct 2014 09:28:42 +0000
Message-ID: <4593.c59714549@nixpkgs.nixlore.dev>
In-Reply-To: <4593@nixpkgs.nixlore.dev>
References: <4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4593#issuecomment-59714549
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this should work:

```
fileSystems."/tmp" =
  { fsType = "tmpfs"
    options = "mode=1777,strictatime,size=${config.boot.tmpSize}";
  };
```

We can also add `neededForBoot = true` to cause it to be mounted in the initrd.
