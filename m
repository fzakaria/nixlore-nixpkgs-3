From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: staruml: unable to load old files, broken devtools, locale warnings
Date: Wed, 16 May 2018 09:37:11 +0000
Message-ID: <40585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40585
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm encountering more issues with staruml, possibly introduced by
https://github.com/NixOS/nixpkgs/pull/40551.

### Locale warning

```
(process:18045): Gtk-WARNING **: 11:26:46.762: Locale not supported by C library.
	Using the fallback 'C' locale.
```

My setup:

```
$ locale                 
LANG=en_US.UTF-8
LC_CTYPE=en_US.UTF-8
LC_NUMERIC="en_US.UTF-8"
LC_TIME="en_US.UTF-8"
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
```

### devtools feature is missing glibc
When trying to activate the developer tools from *Debug -> Show Devools*, the following error appears in the terminal:

```
/nix/store/h8y6llgmi366vi6z6zx1yh84mb0ghd80-chromium-66.0.3359.139/libexec/chromium/chromium: /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6: version `GLIBC_2.27' not found (required by /nix/store/izpra5d6slpacbq8mgx5vanz5axv9fny-systemd-238-lib/lib/libsystemd.so.0)
```

### Opening previous diagrams fails
Unfortunately I haven't yet found a real indicator for why this is failing. 

### Steps to reproduce
Install staruml from https://github.com/NixOS/nixpkgs/commit/4c2913215c9b1139a2d4a1afe1f831c8bcc06b4f.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40585
