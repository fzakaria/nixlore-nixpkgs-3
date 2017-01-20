From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheWrapper broken
Date: Fri, 20 Jan 2017 16:52:07 +0000
Message-ID: <21984.c274121363@nixpkgs.nixlore.dev>
In-Reply-To: <21984@nixpkgs.nixlore.dev>
References: <21984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21984#issuecomment-274121363
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try https://github.com/Ericson2314/nixpkgs/tree/ccache-fix (I did not test at all, idea is good but sorry if there is typos.)

A temporary workaround (if my diagnosis is correct) would be
```nix
let # for syntax highlighting 

nixpkgs.config = {
  replaceStdenv = { pkgs }: trace "Enabling CCACHE" pkgs.ccacheStdenv.override {
    ccacheWrapper = pkgs.lib.overrideDerivation (pkgs.ccacheWrapper.override {
        extraConfig = ''export CCACHE_COMPRESS=1 CCACHE_BASEDIR=/tmp CCACHE_DIR=/build/.ccache CCACHE_UMASK=002 CCACHE_MAXSIZE=5G'';
        }) (p: {
    }); # BTW should that paren by there? I'm just copying you above
  };

  packageOverrides = _: {
    ccacheWrapper = stdenv.cc;
  }
};
