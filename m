From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: fix darwin build
Date: Sat, 20 Apr 2019 07:28:55 +0000
Message-ID: <59795.c485066385@nixpkgs.nixlore.dev>
In-Reply-To: <59795@nixpkgs.nixlore.dev>
References: <59795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59795#issuecomment-485066385
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like samba is still broken on macOS (10.12) after this PR. The build does succeed now, but the binaries don't work:

```
$ nix-build -A samba .
/nix/store/1jaskd4fvvhdp9i9bxjkhvvz1n5jkfmy-samba-4.10.2

$ /nix/store/1jaskd4fvvhdp9i9bxjkhvvz1n5jkfmy-samba-4.10.2/bin/smbstatus
dyld: Library not loaded: /private/tmp/nix-build-samba-4.10.2.drv-0/samba-4.10.2/bin/default/librpc/libndr.dylib
  Referenced from: /nix/store/1jaskd4fvvhdp9i9bxjkhvvz1n5jkfmy-samba-4.10.2/bin/smbstatus
  Reason: image not found
zsh: abort      /nix/store/1jaskd4fvvhdp9i9bxjkhvvz1n5jkfmy-samba-4.10.2/bin/smbstatus

$ /nix/store/1jaskd4fvvhdp9i9bxjkhvvz1n5jkfmy-samba-4.10.2/bin/smbd
dyld: Library not loaded: /private/tmp/nix-build-samba-4.10.2.drv-0/samba-4.10.2/bin/default/lib/util/libsamba-util.dylib
  Referenced from: /nix/store/1jaskd4fvvhdp9i9bxjkhvvz1n5jkfmy-samba-4.10.2/bin/smbd
  Reason: image not found
zsh: abort      /nix/store/1jaskd4fvvhdp9i9bxjkhvvz1n5jkfmy-samba-4.10.2/bin/smbd
```
