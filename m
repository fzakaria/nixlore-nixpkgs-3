From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Sat, 31 Aug 2019 11:25:28 +0000
Message-ID: <61684.c526822800@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-526822800
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


To summarise how PATH order is determined in temporary environments:

In nix-shell, order matters:

    ~ $ nix-shell -p ruby_2_6 -p bundler --run 'which bundle'
    /nix/store/0cqkbznpnvjw1lwkq05dh0psyykzqw3z-ruby-2.6.3/bin/bundle
    ~ $ nix-shell -p bundler -p ruby_2_6 --run 'which bundle'
    /nix/store/zqbn9k0rk06bllxk1k2wk5xs1q1j6m5z-bundler-1.17.2/bin/bundle

So, users need to always put Bundler first.

In nix run, order doesn't matter and paths are always sorted
reverse-lexicographically:

    ~ $ nix run -f '<nixpkgs>' bundler ruby_2_6 -c which bundle
    /nix/store/zqbn9k0rk06bllxk1k2wk5xs1q1j6m5z-bundler-1.17.2/bin/bundle
    ~ $ nix run -f '<nixpkgs>' ruby_2_6 bundler -c which bundle
    /nix/store/zqbn9k0rk06bllxk1k2wk5xs1q1j6m5z-bundler-1.17.2/bin/bundle

    ~ $ env -i nix run -f /home/src/nixlib bash hello coreutils ruby_2_6 bundler -c sh -c 'echo $PATH' | tr : '\n'
    /nix/store/zqbn9k0rk06bllxk1k2wk5xs1q1j6m5z-bundler-1.17.2/bin
    /nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23/bin
    /nix/store/k8lhqzpaaymshchz8ky3z4653h4kln9d-coreutils-8.31/bin
    /nix/store/d31xwav4imnlpw7zk2ipsc6szbi8dp4k-hello-2.10/bin
    /nix/store/0cqkbznpnvjw1lwkq05dh0psyykzqw3z-ruby-2.6.3/bin

It does not appear that there is anything we can do in Nixpkgs
(e.g. setting meta.priority) to alter this order. So, while this isn't
ideal, improving it is out of scope for this PR (and Nixpkgs in
general), and needs to be a change in Nix.
