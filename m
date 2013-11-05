From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Update to 1.6.1
Date: Tue, 05 Nov 2013 15:45:17 +0000
Message-ID: <1175.c27783561@nixpkgs.nixlore.dev>
In-Reply-To: <1175@nixpkgs.nixlore.dev>
References: <1175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1175#issuecomment-27783561
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test it as follows:

```
$ echo 'with import ./. {}; vmTools.runInLinuxVM (runCommand "foo" {} "date; exit 1")' | nix-build -
Thu Oct 31 10:17:59 UTC 2013
[    0.400772] Power down.
```

This is with 1.6.1, so the problem still occurs. I'm using Linux 3.4.67 as the host kernel btw, that might matter.
