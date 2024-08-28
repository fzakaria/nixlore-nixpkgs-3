From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Wed, 28 Aug 2024 16:38:48 +0000
Message-ID: <32556.c2315814669@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-2315814669
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codeiimon Thank you! This comment led me down the right track. It also does work without the lines to disable the logs, for what it's worth. `i915.fastboot=1` seems to prevent the display of the console again between Plymouth closing and the display manager starting.

An alternative method that doesn't require adding any new modules in the initrd image is to force Plymouth to use the SimpleDRM driver. By default it hesitates to do so (waiting for some udev probing to detect "better" options), but reluctantly ends up using it after an annoyingly long timeout. You can tell it to go for SimpleDRM immediately by adding `plymouth.use-simpledrm` to the kernel command line:

```
boot.kernelParams = [
  ...
  plymouth.use-simpledrm
  ...
];
```

(It seems that the Plymouth developers are considering making this the default in future versions: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/110)

Here is a full, minimal, example:
```
  boot.loader.systemd-boot.enable = true; # For reference, since I see no reason why this wouldn't work with other bootloaders.

  boot.initrd.systemd.enable = true; # (optional, experimental) Needed to show the decryption prompt in Plymouth.
  boot.plymouth.enable = true;
  boot.kernelParams = [
    "plymouth.use-simpledrm"
  ];
```

(note that `"splash"` isn't strictly needed either, since it should already be added by `boot.plymouth.enable = true;`).

---

As for the flicker free boot sequence mentioned in previous posts, I found this summary of how Fedora does it on Intel GPU machines, though it might be out of date compared to what they're currently doing: https://fedoraproject.org/wiki/Changes/FlickerFreeBoot It relies on that `i915.fastboot` parameter. I assume this means that the initrd does need to bundle the `i915` module.
