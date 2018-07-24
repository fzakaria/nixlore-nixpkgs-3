From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Tue, 24 Jul 2018 08:16:02 +0000
Message-ID: <29441.c407321758@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-407321758
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij is there a reason why you are not using keyfiles? I currently have a `3MB` partition encrypted with LUKS and once it's unlocked, the corresponding `/dev/mapper` device is used for the rest of my partitions. Relevant hardware section:

```nix
  boot.initrd.luks.devices = {
    cryptkey = {
      device = "/dev/disk/by-uuid/3830842b-a589-45e0-a51d-4ed516472575";
    };

    cryptroot = {
      device = "/dev/disk/by-uuid/ec133595-6294-4756-95ea-3891297f6477";
      keyFile = "/dev/mapper/cryptkey";
    };

    cryptswap = {
      device = "/dev/disk/by-uuid/71aab354-3872-4316-a26c-b4090d73275c";
      keyFile = "/dev/mapper/cryptkey";
    };
  };
```

With this technique, I only have to type my password once and the rest of the devices use the shared partition as the key-file.
