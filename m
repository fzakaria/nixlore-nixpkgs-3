From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Wed, 03 Sep 2014 23:57:10 +0000
Message-ID: <3661.c54386418@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-54386418
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great work. I was able to build _almost_ everything. I could not, however, build nix itself. I am currently looking into the issue, but this seems like the first error:

```
/nix/store/q0bdfywqiw5ld8m29v2xp3ff4hsd8k0s-perl-5.16.3/lib/perl5/5.16.3/darwin-2level/CORE/pad.h:236:17: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
              "Pad 0x%"UVxf"[0x%"UVxf"] set_cur    depth=%d\n", \

/nix/store/q0bdfywqiw5ld8m29v2xp3ff4hsd8k0s-perl-5.16.3/lib/perl5/5.16.3/darwin-2level/CORE/pad.h:236:27: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
              "Pad 0x%"UVxf"[0x%"UVxf"] set_cur    depth=%d\n", \
                                 ^

/nix/store/q0bdfywqiw5ld8m29v2xp3ff4hsd8k0s-perl-5.16.3/lib/perl5/5.16.3/darwin-2level/CORE/pad.h:254:17: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
              "Pad 0x%"UVxf"[0x%"UVxf"] save_local\n",          \
                       ^

/nix/store/q0bdfywqiw5ld8m29v2xp3ff4hsd8k0s-perl-5.16.3/lib/perl5/5.16.3/darwin-2level/CORE/pad.h:254:27: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
              "Pad 0x%"UVxf"[0x%"UVxf"] save_local\n",          \
                                 ^

/nix/store/q0bdfywqiw5ld8m29v2xp3ff4hsd8k0s-perl-5.16.3/lib/perl5/5.16.3/darwin-2level/CORE/pad.h:262:17: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
              "Pad 0x%"UVxf"[0x%"UVxf"] restore_local\n",       \
                       ^

/nix/store/q0bdfywqiw5ld8m29v2xp3ff4hsd8k0s-perl-5.16.3/lib/perl5/5.16.3/darwin-2level/CORE/pad.h:262:27: error: invalid suffix on literal; C++11 requires a space between literal and identifier [-Wreserved-user-defined-literal]
              "Pad 0x%"UVxf"[0x%"UVxf"] restore_local\n",       \
                                 ^
```

**EDIT:** I was able to fix that issue by adding `-std=gnu++98` to `CXXFLAGS` in `configureFlags`. I then get a whole bunch of test failures, so now I'm looking into that.
