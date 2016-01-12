From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Tue, 12 Jan 2016 22:06:15 +0000
Message-ID: <12330.c171075230@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-171075230
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga Did this.

I'm getting:
```
[...]
[100%] Built target ycm_support_libs
warning: GOPATH set to GOROOT (/nix/store/wgyczlf937zdvmb4qpkwkh5yna1i6a4r-go-1.5.2/share/go) has no effect
    Updating registry `https://github.com/rust-lang/crates.io-index`
An unknown error occurred

To learn more, run the command again with --verbose.
Traceback (most recent call last):
  File "../third_party/ycmd/build.py", line 327, in <module>
    Main()
  File "../third_party/ycmd/build.py", line 324, in Main
    BuildRacerd()
  File "../third_party/ycmd/build.py", line 296, in BuildRacerd
    subprocess.check_call( [ 'cargo', 'build', '--release' ] )
  File "/nix/store/y4f8fr5nqizn5ii9vp5wwj0wwlkmds33-python-2.7.11/lib/python2.7/subprocess.py", line 540, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['cargo', 'build', '--release']' returned non-zero exit status 101
builder for ‘/nix/store/fc848gjd3f5ac13gy7zijlyzgiqjmiv2-vimplugin-youcompleteme-2016-01-16.drv’ failed with exit code 1
error: build of ‘/nix/store/fc848gjd3f5ac13gy7zijlyzgiqjmiv2-vimplugin-youcompleteme-2016-01-16.drv’ failed

```
