From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Mon, 25 Feb 2019 12:37:37 +0000
Message-ID: <56338.c466995854@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-466995854
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau I just tried it and I had the same issue - everything builds perfectly and help and commands work, however going to definition via `^]` does not. It does via `:GoDef` though.

1. Build Neovim using the command you provided in https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-466984094

2. `./result/bin/nvim test.go` and paste following contents:
```go
package main

import (
	"fmt"
)

func main() {
	fmt.Println()
}
```

3. Put cursor on `fmt.Println` line at first character of `fmt` - `f`
4. Press `^]`
5. Observe following output below:
```
E433: No tags file
E426: tag not found: fmt
Press ENTER or type command to continue
```
6. From the same position do `:GoDef`
7. Cursor is moved above to `"fmt"` line in `import()` block. Observe following output below:
```
vim-go: [searching declaration] SUCCESS 
```

Now repeat the steps 1-4, but build `nvim` via:
```
nix-build -E 'with (import ./. {}); neovim.override { configure = { plug.plugins = [ vimPlugins.vim-go ]; }; }'
```

Now `^]` works properly(same as `:GoDef`) and cursor is moved to `"fmt"`
Observe following output below:
```
vim-go: [searching declaration] SUCCESS
```

No idea why this happens - I tried to investigate what caused this difference in behavior, I assumed that `vim-plug` does some kind of "magic", since the native plugin manager failed to produce this behavior but did not find anything funky in the source code of it.
