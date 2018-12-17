From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Mon, 17 Dec 2018 23:38:27 +0000
Message-ID: <52439.c448040523@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-448040523
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I revert the commit above on top of 3ab361cb57b1c37a46b568e97d2e5025a1361c0c, I get this when running `opencv`'s tests:

```
      Feature Detection
        houghLinesP:                                 
  libgomp: Out of memory allocating 927712937064 bytes
```

927 GB, nice.

The next time I run it, I get something different:

```
    Feature Detection
      houghLinesP:                                 
libgomp: Thread creation failed: Resource temporarily unavailable
free(): invalid pointer
```

So looks like `master` isn't happy with `openblas-0.3.1`.
