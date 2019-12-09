From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Mon, 09 Dec 2019 00:27:13 +0000
Message-ID: <72401.c563016370@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-563016370
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the top post talks about an *initramfs* while the now proposed PR #74842 modifies the current *initrd* of NixOS: Are people aware that *initramfs* and *initrd* are different approaches at the same problem but not the same thing?

An *initrd* is a virtual compressed whole file system, while an *initramfs* is a compressed cpio archive.

And are there any strong preferences for or against one of them? I just noticed that most of my used other distributions (openSUSE, Arch, Gentoo) have switched to using an initramfs.

**Edit**:

```
$ zcat /boot/kernels/527b7y8rfds7r6qkmsg1bn4q2k4iqyyp-initrd-linux-4.19.87-initrd |file -
/dev/stdin: ASCII cpio archive (SVR4 with no CRC)
```

So it turns out that NixOS' current *initrd* already is an *initramfs* and everyone is using the wrong terminology?!
