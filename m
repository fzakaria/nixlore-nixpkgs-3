From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrobuilder: 2018_04_28 -> 2018_06_29
Date: Sat, 30 Jun 2018 12:12:56 +0000
Message-ID: <42810.c401537333@nixpkgs.nixlore.dev>
In-Reply-To: <42810@nixpkgs.nixlore.dev>
References: <42810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42810#issuecomment-401537333
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
        util_test.go:87: Failed to verify: testfile with detached signature
                Failed to create keyring: gpg: keybox '/build/distrobuilder.713647054/pubring.kbx' created
                gpg: keyserver receive failed: No such file or directory
```

Looks like the test fails in the sandbox because it tries to download a key from a keyserver. No network access in the sandbox. You can try to pre-download the key with `fetchurl` during build or disable the failing test. If this doesn't help, disable tests altogether again.

I recommend to enable sandboxing on your system because it's safer, and it will help you catch these errors.
