From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim: init wrapper
Date: Tue, 16 Jan 2018 05:27:09 +0000
Message-ID: <33639.c357857466@nixpkgs.nixlore.dev>
In-Reply-To: <33639@nixpkgs.nixlore.dev>
References: <33639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33639#issuecomment-357857466
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails on darwin because [`share/applications/nvim.desktop` is not created on darwin](https://github.com/neovim/neovim/blob/c06995b34d604a37f80ee1174fcb3530dbd59206/runtime/CMakeLists.txt#L118):
```
post-installation fixup
gzipping man pages under /nix/store/1pyacq3ac3kgxrq8ad1zj2r1sp76qqfm-neovim-unwrapped-0.2.1/share/man/
strip is /nix/store/bhfkh37smh9lc5bngdha6zx98k6w6cgd-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1pyacq3ac3kgxrq8ad1zj2r1sp76qqfm-neovim-unwrapped-0.2.1/bin
patching script interpreter paths in /nix/store/1pyacq3ac3kgxrq8ad1zj2r1sp76qqfm-neovim-unwrapped-0.2.1
/nix/store/1pyacq3ac3kgxrq8ad1zj2r1sp76qqfm-neovim-unwrapped-0.2.1/share/nvim/runtime/macros/less.sh: interpreter directive changed from "/bin/sh" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/sh"
building path(s) ‘/nix/store/yx3c7cvdllakxci8pn9dxhrm328rqi8r-neovim’
substitute(): ERROR: file '/nix/store/1pyacq3ac3kgxrq8ad1zj2r1sp76qqfm-neovim-unwrapped-0.2.1/share/applications/nvim.desktop' does not exist
builder for ‘/nix/store/2p9jsn7qrxhnlp35avbqdavdm0v3wg94-neovim.drv’ failed with exit code 1
error: build of ‘/nix/store/2p9jsn7qrxhnlp35avbqdavdm0v3wg94-neovim.drv’ failed
```
@teto Could you fix this?
