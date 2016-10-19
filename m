From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oracle JDK no longer installable due to missing downloads
Date: Wed, 19 Oct 2016 15:48:23 +0000
Message-ID: <19690.c254854563@nixpkgs.nixlore.dev>
In-Reply-To: <19690@nixpkgs.nixlore.dev>
References: <19690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19690#issuecomment-254854563
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I try to install Oracle JDK, it looks like this:

```
~> nix-env -i oraclejdk
installing ‘oraclejdk-8u102’
these derivations will be built:
  /nix/store/95nbz2hv1mkbagnixrqi55cnw7dbr0il-jdk-8u102-linux-x64.tar.gz.drv
  /nix/store/mp4gl0l9hgi7ybybsahmv6f6j8k2zmr8-oraclejdk-8u102.drv
these paths will be fetched (2.99 MiB download, 8.28 MiB unpacked):
  /nix/store/3spv495g80l4fzavczl8bahnkzi2nxi3-libav-0.8.17
  /nix/store/5ap0w9wvx3lx8im1x6k0kqq2hzrib4lm-pango-1.40.2-bin
  /nix/store/mlqr12j3yc032vn7ac5yjzhjyw4r91as-libav-0.8.17-bin
  /nix/store/x5rzzvpcf9sj29h6b55q4wpqgqg5szdq-libxslt-1.1.29-bin
fetching path ‘/nix/store/3spv495g80l4fzavczl8bahnkzi2nxi3-libav-0.8.17’...
fetching path ‘/nix/store/x5rzzvpcf9sj29h6b55q4wpqgqg5szdq-libxslt-1.1.29-bin’...
fetching path ‘/nix/store/5ap0w9wvx3lx8im1x6k0kqq2hzrib4lm-pango-1.40.2-bin’...
building path(s) ‘/nix/store/yx27ad4sn2l3bvzyyilyxhy2w254bjdg-jdk-8u102-linux-x64.tar.gz’

***
Unfortunately, we cannot download file jdk-8u102-linux-x64.tar.gz automatically.
Please go to http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 jdk-8u102-linux-x64.tar.gz
or
  nix-prefetch-url --type sha256 file:///path/to/jdk-8u102-linux-x64.tar.gz

***

builder for ‘/nix/store/95nbz2hv1mkbagnixrqi55cnw7dbr0il-jdk-8u102-linux-x64.tar.gz.drv’ failed to produce output path ‘/nix/store/yx27ad4sn2l3bvzyyilyxhy2w254bjdg-jdk-8u102-linux-x64.tar.gz’
killing process 11742
killing process 11741
killing process 11740
cannot build derivation ‘/nix/store/mp4gl0l9hgi7ybybsahmv6f6j8k2zmr8-oraclejdk-8u102.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mp4gl0l9hgi7ybybsahmv6f6j8k2zmr8-oraclejdk-8u102.drv’ failed
exit 1
```

You can find 8u111 there. I agree it is a little confusing because 8u102 is nowhere on that page (the page always points to the latest Oracle JDK).
If you go to http://www.oracle.com/technetwork/java/javase/downloads/index.html you can find 8u102 in the `Java Archive`
