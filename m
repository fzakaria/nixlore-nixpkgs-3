From: "lostdj" <lostdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Grub Update
Date: Sat, 30 Aug 2014 14:32:22 +0000
Message-ID: <2449.c53959955@nixpkgs.nixlore.dev>
In-Reply-To: <2449@nixpkgs.nixlore.dev>
References: <2449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2449#issuecomment-53959955
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I just found that it's impossible to build grub2 with zfsSupport = false:

```
environment.systemPackages = with pkgs; [ grub2 ]
```

->

```
GRUB2 will be compiled with following components:
With libzfs support: Yes
```

Now with

```
nixpkgs.config.packageOverrides = pkgs: { grub2 = pkgs.grub2.override { zfsSupport = false; }; };
```

it's the same.

But if I modify grub/2.0x.nix like this:

```
  zfsSupportStr = if zfsSupport then "true" else "false";
  preConfigure =
    ''
       echo "${zfsSupportStr}"


       for i in "tests/util/"*.in
       ... ... ...
```

Then it builds without ZFS support.

I mean... Wat? :)

---

Gotta say, it's a very magical package. Been messing with it and even asserts do not work as expected. Or I'm just stupid. Anyhow, placing forced `zfsSupport = false` in an impl. section solved it.
