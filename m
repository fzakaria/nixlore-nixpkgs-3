From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox bin 69.0.1
Date: Sat, 21 Sep 2019 04:21:00 +0000
Message-ID: <69099.c533766268@nixpkgs.nixlore.dev>
In-Reply-To: <69099@nixpkgs.nixlore.dev>
References: <69099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69099#issuecomment-533766268
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages are successfully built with this PR rebased on master (d8adf06d355e9f49c86089c7231202094f4ede05).
```
$ nix-build -I nixpkgs=. --keep-failed --keep-going -A pkgs.adoptopenjdk-icedtea-web -A pkgs.xulrunner -A pkgs.mozplugger -A pkgs.slimerjs
/nix/store/ra3r99yc84k430viqxcvcz6ygbdkjfaz-adoptopenjdk-icedtea-web-1.8.3
/nix/store/k9akv5bbqnjy7plq8pja0kxp76sfz7x7-firefox-unwrapped-69.0.1
/nix/store/fpr7lj7wyqf3grww4ms5klq90c33pqyk-mozplugger-2.1.6
/nix/store/nnnzqhsm7jj7m1cdzj68igdq84limbyc-slimerjs-1.0.0

$ nix-build -I nixpkgs=. --keep-failed --keep-going -A pkgs.firefox
/nix/store/mkk0f8amxbpidrzdppx4k34mpj9msxf6-firefox-69.0.1

$ git log HEAD...HEAD^^^
commit 6d1e1c970af456a58aa5cfa57e84149ae543bf56 (HEAD -> tmp)
Author: taku0 <mxxouy6x3m_github@tatapa.org>
Date:   Thu Sep 19 21:50:43 2019 +0900

    firefox: 69.0 -> 69.0.1

commit 5013dc6484de37dfa4177c015b092c3f70750d52
Author: taku0 <mxxouy6x3m_github@tatapa.org>
Date:   Thu Sep 19 21:43:32 2019 +0900

    firefox-bin: 69.0 -> 69.0.1

commit d8adf06d355e9f49c86089c7231202094f4ede05 (upstream/master, origin/master, origin/HEAD, master)
Author: Matthew Bauer <mjbauer95@gmail.com>
Date:   Fri Mar 8 20:06:22 2019 -0500

    release.nix: remove firefox-unwrapped from darwin-tested
    
    Unfortunately it is broken and I won’t have time to fix right now.
    Most likely we will have to wait until the macOS 10.12 update to get
    this one working again.
    
    (cherry picked from commit 70f1335f8d64d1f8451b891d4fca4af08e607d09)
```
