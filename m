From: "antonsmetanin" <antonsmetanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity-editor from unity3d cannot find libnss3.so
Date: Mon, 15 Jun 2020 01:43:31 +0000
Message-ID: <86639.c643859769@nixpkgs.nixlore.dev>
In-Reply-To: <86639@nixpkgs.nixlore.dev>
References: <86639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86639#issuecomment-643859769
X-GitHub-Login: antonsmetanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regular expression does not match because `file -b` for libcef.so gives the following result when executed in the build script:
```
ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), statically linked, BuildID[sha1]=5229b493dda90f6790b0f97eca1ed3743c30d02f, not stripped
```

And this is when I run the command manually after the build:
```
ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, BuildID[sha1]=5229b493dda90f6790b0f97eca1ed3743c30d02f, not stripped
```

What could possibly cause this?
