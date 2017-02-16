From: "afldcr" <afldcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Thu, 16 Feb 2017 16:48:36 +0000
Message-ID: <21991.c280387700@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-280387700
X-GitHub-Login: afldcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey y'all-- regarding gpg not being able to see the key, it's actually a bug with gpg itself.

https://bugs.gnupg.org/gnupg/issue2933

It can be "fixed" by adding `pcsclite` to `extraPackages` and changing the contents of `.gnupg/scdaemon.conf` to

```
pcsc-driver /run/current-system/sw/lib/libpcsclite.so
card-timeout 5
disable-ccid
```

Kill scdaemon and gpg and gpg will work on non root users again.

That said, the output of `pcscd.service` is still filled with errors :/
