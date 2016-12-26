From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxMac: fixed main compile on 10.6
Date: Mon, 26 Dec 2016 20:31:00 +0000
Message-ID: <21410.r14416315@nixpkgs.nixlore.dev>
In-Reply-To: <21410@nixpkgs.nixlore.dev>
References: <21410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21410#pullrequestreview-14416315
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build still fails for me.

```
In file included from ./include/wx/mac/private.h:4:
./include/wx/mac/carbon/private.h:1459:9: error: unknown type name 'Cursor'; did you mean 'NSCursor'?
typedef Cursor ClassicCursor;
        ^~~~~~
        NSCursor
./include/wx/defs.h:2508:28: note: 'NSCursor' declared here
DECLARE_WXCOCOA_OBJC_CLASS(NSCursor);
                           ^
./include/wx/defs.h:2486:16: note: expanded from macro 'DECLARE_WXCOCOA_OBJC_CLASS'
typedef struct klass *WX_##klass
               ^
60 warnings and 1 error generated.
make: *** [Makefile:21236: basedll_encconv.o] Error 1
```
