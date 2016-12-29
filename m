From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS VMs: `boot.tmpOnTmpfs` tmpfs masks 9P mount-points
Date: Thu, 29 Dec 2016 23:59:50 +0000
Message-ID: <21490.c269712567@nixpkgs.nixlore.dev>
In-Reply-To: <21490@nixpkgs.nixlore.dev>
References: <21490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21490#issuecomment-269712567
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting the following in the VM's configuration:

```
boot.tmpOnTmpfs = false;
fileSystems."/tmp" = {
  device = "tmpfs";
  fsType = "tmpfs";
  neededForBoot = true;
};
```

This resulted in the 9P directories being accessible, but no tmpfs being visibly mounted at `/tmp` (according to `findmnt`).
