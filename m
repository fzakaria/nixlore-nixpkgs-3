From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: use uuid instead of device if possible
Date: Fri, 23 Oct 2020 22:45:37 +0000
Message-ID: <27789.c715621266@nixpkgs.nixlore.dev>
In-Reply-To: <27789@nixpkgs.nixlore.dev>
References: <27789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27789#issuecomment-715621266
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still happens on current nixos-20.03 with multi-device btrfs:

```

  fileSystems."/btrfsy-biscuit-base/random" =
    { device = "/dev/sdb";
      fsType = "btrfs";
      options = [ "subvol=random" ];
    };
```
