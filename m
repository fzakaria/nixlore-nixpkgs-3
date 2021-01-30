From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding mount options for swap
Date: Sat, 30 Jan 2021 18:39:55 +0000
Message-ID: <6603.c770261469@nixpkgs.nixlore.dev>
In-Reply-To: <6603@nixpkgs.nixlore.dev>
References: <6603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6603#issuecomment-770261469
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if both `swapDevices` and `filesystems."swap"` options are in use?

```nix
  swapDevices =
    [ { device = "/dev/disk/by-uuid/01e66ce4-d26c-4454-a000-1df1329998e7"; }
    ];

  fileSystems."swap" = {
    label = "swap";
    fsType = "swap";
    mountPoint = "none";
    options = [ "defaults" "discard" ];
  };
```
/etc/fstab gets 2 entries:

```
# Filesystems.
/dev/disk/by-label/swap none swap defaults,discard=once 0 2

# Swap devices.
/dev/disk/by-uuid/01e66ce4-d26c-4454-a000-1df1329998e7 none swap
```

Interestingly, the nixos-generate-config `swapDevices` options is placed in a lower part of /etc/fstab. There is hope that the first entry gets precedence. But I don't know any mean of checking [if `discard=once` gets applied](https://unix.stackexchange.com/questions/323326/find-the-swap-options-currently-in-use).

---

_@gcerar, the issue still unresolved. Can you reopen, please?_
