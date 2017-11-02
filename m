From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing kdesu
Date: Thu, 02 Nov 2017 05:09:58 +0000
Message-ID: <28426.c341319281@nixpkgs.nixlore.dev>
In-Reply-To: <28426@nixpkgs.nixlore.dev>
References: <28426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28426#issuecomment-341319281
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel `kdesu` gets built and installed more or less correctly (it works and everything) but the `kdesu` binary doesn't end up on the path. The full path is `${pkgs.kde-cli-tools}/lib/libexec/kf5/kdesu`. Should we just symlink it to `$out/bin` in the `kdesu` package?

@razvan-panda @silverhook you can launch kdesu with
```
$(nix-build '<nixpkgs>' -A kde-cli-tools --no-out-link)/lib/libexec/kf5/kdesu
```
If you don't want to invoke nix-build all the time just to use the command, you can use:
```
nix-build '<nixpkgs>' -A kde-cli-tools -o kde-cli-tools
ln -s "$PWD"/kde-cli-tools/lib/libexec/kf5/kdesu ~/.local/bin
```
Note that the latter choice will 'save' the copy of `kdesu` produced by that first `nix-build` invocation, and it will stay the same even if you upgrade your system. You'll want to remove that link once this issue is fixed, so that the system can just handle it.
