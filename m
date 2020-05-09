From: "Robertof" <Robertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 4.2.0 -> 5.0.0
Date: Sat, 09 May 2020 15:27:18 +0000
Message-ID: <86291.c626192554@nixpkgs.nixlore.dev>
In-Reply-To: <86291@nixpkgs.nixlore.dev>
References: <86291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86291#issuecomment-626192554
X-GitHub-Login: Robertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that using the existing derivation (4.2.0) the guest agent is built, even if not necessary/used at all:

```
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0 --bindir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/bin --sbindir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/sbin --includedir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/include --oldincludedir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/include --mandir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/share/man --infodir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/share/info --docdir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/share/doc/ --libdir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/lib --libexecdir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/libexec --localedir=/nix/store/s8cv8wa06d16w77ws1fnjf3f1amfq92l-qemu-4.2.0/share/locale --audio-drv-list=alsa\, --sysconfdir=/etc --localstatedir=/var --enable-docs --enable-numa --target-list=aarch64-linux-user --enable-linux-aio
[...]
build guest agent yes
```

So either we always build the guest agent even if unneeded or add some logic which detects when it's built and when not.
