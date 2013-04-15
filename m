From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] experimental/ati
Date: Mon, 15 Apr 2013 13:01:38 +0000
Message-ID: <462.c16383213@nixpkgs.nixlore.dev>
In-Reply-To: <462@nixpkgs.nixlore.dev>
References: <462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462#issuecomment-16383213
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Older open office writer cannot be started due to newer libXext failing with

```
/nix/store/ky0wl3jvvflnh6zymxiq5rrq0w83pff1-openoffice.org-3.2.1/lib/openoffice/openoffice.org3/program/soffice.bin: /nix/store/vxycd107wjbhcj720hzkw2px7s7kr724-glibc-2.12.2/lib/libc.so.6: version `GLIBC_2.14' not found (required by /run/opengl-driver/lib/libXext.so.6)
```

So maybe the better fix is to make applications like blender point to libXext instead of globaly providing it using LD_LIBRARY_PATH?
