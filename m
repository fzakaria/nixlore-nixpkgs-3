From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine fails to execute 64bit binaries
Date: Wed, 23 Aug 2017 02:32:47 +0000
Message-ID: <28486.c324204096@nixpkgs.nixlore.dev>
In-Reply-To: <28486@nixpkgs.nixlore.dev>
References: <28486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28486#issuecomment-324204096
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure I see the same issue (unstable, wineWow). The less verbose error output that I get when running anything is:
```
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  154 (GLX)
  Minor opcode of failed request:  3 (X_GLXCreateContext)
  Value in failed request:  0x0
  Serial number of failed request:  168
  Current serial number in output stream:  172
```

I'm using nvidia driver and have `opengl.driSupport32Bit` enabled.

_Edit: Turns out this isn't the same issue._
