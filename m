From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update: neovim
Date: Sun, 24 May 2015 09:04:08 +0000
Message-ID: <7956.c104995590@nixpkgs.nixlore.dev>
In-Reply-To: <7956@nixpkgs.nixlore.dev>
References: <7956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7956#issuecomment-104995590
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated the PR. It includes the libs from the neovim project now.

Unfortunately, I cannot build due to a build error (which shouldn't occour, I guess). Can you reproduce?

```
[ 81%] Building C object src/nvim/CMakeFiles/nvim.dir/tui/tui.c.o
/tmp/nix-build-neovim-nightly.drv-7/neovim-8ef5a61/src/nvim/tui/tui.c: In function 'tui_start':
/tmp/nix-build-neovim-nightly.drv-7/neovim-8ef5a61/src/nvim/tui/tui.c:128:41: error: 'UV_TTY_MODE_RAW' undeclared (first use in this function)
   uv_tty_set_mode(&data->output_handle, UV_TTY_MODE_RAW);
                                         ^
/tmp/nix-build-neovim-nightly.drv-7/neovim-8ef5a61/src/nvim/tui/tui.c:128:41: note: each undeclared identifier is reported only once for each function it appears in
src/nvim/CMakeFiles/nvim.dir/build.make:3051: recipe for target 'src/nvim/CMakeFiles/nvim.dir/tui/tui.c.o' failed
make[2]: *** [src/nvim/CMakeFiles/nvim.dir/tui/tui.c.o] Error 1
CMakeFiles/Makefile2:110: recipe for target 'src/nvim/CMakeFiles/nvim.dir/all' failed
make[1]: *** [src/nvim/CMakeFiles/nvim.dir/all] Error 2
Makefile:116: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/amrd1h0k5p6ij78dvrrlfwn322gmz57r-neovim-nightly.drv’ failed with exit code 2
error: build of ‘/nix/store/amrd1h0k5p6ij78dvrrlfwn322gmz57r-neovim-nightly.drv’ failed
```
