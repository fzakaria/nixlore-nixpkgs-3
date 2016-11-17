From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: scdaemon built with gnupg21 crashes on startup
Date: Thu, 17 Nov 2016 21:42:19 +0000
Message-ID: <20484.c261378684@nixpkgs.nixlore.dev>
In-Reply-To: <20484@nixpkgs.nixlore.dev>
References: <20484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20484#issuecomment-261378684
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin That works! So what does this mean?

```
Last login: Thu Nov 17 13:34:40 on ttys012
13:41:51 Vulcan:~ $ ~/.nix-profile/libexec/scdaemon --server --verbose --no-detach
scdaemon[73507]: handler for fd -1 started
Segmentation fault: 11
13:42:00 Vulcan:~ $ DYLD_FRAMEWORK_PATH=/System/Library/Frameworks ~/.nix-profile/libexec/scdaemon --server --verbose --no-detach
scdaemon[73533]: handler for fd -1 started
scdaemon[73533]: detected reader 'Yubico Yubikey 4 OTP+U2F+CCID'
scdaemon[73533]: reader slot 0: not connected
OK GNU Privacy Guard's Smartcard server readyscdaemon[73533]: updating reader 0 (0) status: 0x0000->0x0007 (0->1)
```
