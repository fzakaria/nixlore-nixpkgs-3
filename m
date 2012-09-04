From: "perestoronin" <perestoronin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install worked rails for nixos with ruby-1.9 from nixpkgs
Date: Tue, 04 Sep 2012 14:01:06 +0000
Message-ID: <120.c8263776@nixpkgs.nixlore.dev>
In-Reply-To: <120@nixpkgs.nixlore.dev>
References: <120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120#issuecomment-8263776
X-GitHub-Login: perestoronin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you.

Later I'll test your recommendations for server based on NixOS (now it's still work on Gentoo)
But now I found temporary solution to use rvm on notebooks with NixOS for study NixOS, rails and haskell.

It's enough:

pkgs:
        git
        gcc
        bash
        curl
        openssl
        sqlite
        patch
        readline
        zlib
        libyaml
        #iconv
        libxml2
        libxslt
        libtool
        bison
        v8
        nodejs

curl -L https://get.rvm.io | bash -s stable
source /etc/profile.d/rvm.sh
rvm pkg install zlib
rvm pkg install readline
rvm pkg install openssl
rvm install 1.9.3
// : q
rvm use 1.9.3 --default
rvm use 1.9.3@rails3 --create
rvm use 1.9.3@rails3 --default
gem install rails
gem install sqlite3-ruby -- --with-sqlite3-dir=/nix/store/_sqlite_  // replace to actual path in store
gem install libv8

cd to_your_app
bundle install
