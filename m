From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheStdenv does not pass libc tests
Date: Tue, 09 Dec 2014 00:32:47 +0000
Message-ID: <2387.c66215017@nixpkgs.nixlore.dev>
In-Reply-To: <2387@nixpkgs.nixlore.dev>
References: <2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2387#issuecomment-66215017
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised it worked at all, I need to export those CCACHE vars or they don't make it to `ccache` and then I get complaints when it tries to write to `/homeless-shelter/.ccache`.

I can't reproduce your errors. Here's my `~/.nixpkgs/config.nix`:

``` nix
    { pkgs }:
    {
        replaceStdenv = { pkgs }: pkgs.ccacheStdenv;
        packageOverrides = pkgs: {
          ccacheWrapper = pkgs.ccacheWrapper.override {
            extraConfig = ''
              export CCACHE_COMPRESS=1 CCACHE_DIR=/nix/var/ccache CCACHE_UMASK=002
            '';
          };
        };
    }
```

I created `/nix/var/ccache` as root and gave it 1777 permissions, and then ran `nix-shell ~/nixpkgs/ -A ccacheStdenv` as user. Everything compiled fine and I ended up with 178MB in `/nix/var/ccache` (I cleared it once in the beginning so it's not the compile results of the whole stdenv).

I didn't use chroot, I suppose I'd have to add the cache dir to the allowed dirs then.

Now I'd like to have useCcache nixpkgs option that sets everything up correctly. Also I would like to know how ccache could be made equivalent to the gcc it wraps as far as input hashes are concerned.
