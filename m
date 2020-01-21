From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 21 Jan 2020 19:11:32 +0000
Message-ID: <72029.c576833741@nixpkgs.nixlore.dev>
In-Reply-To: <72029@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#issuecomment-576833741
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so this has been a long time coming.

I've finally addressed your concerns @Infinisil and used this module in a working production setup, polishing one or the other thing. The behaviour now comes as close to "working out of the box" and "confirming to the TPM2 TSS desired setup" as I can think of.

The default configuration now leads to the following device ownership:
```
crw-rw---- 1 root root  10,   224 Jan 20 19:47 /dev/tpm0
crw-rw---- 1 root tss  246, 65536 Jan 20 19:47 /dev/tpmrm0
```
This works for most use cases (where the "device" TCTI is used), however breaks the userspace resource manager, which must run as non-root, but still have access to the TPM device and ships only with D-Bus rules for "tss". Therefore, when using the userspace resource manager, the device is instead owned by "tss", which is then automatically set as the device owner per udev rule. If you want to, you can still override most things.

Quite confusing, but should cause the least troubles.

However, this module is now dependent on #72374 which should be ready too.
Let me know what you think.
