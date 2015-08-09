From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnuradio: rename *-wrapper and *-full attributes to *-with-packages
Date: Sun, 09 Aug 2015 14:58:52 +0000
Message-ID: <9181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9181
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having both *-wrapper and *-full attribute names is rather confusing
(what's the difference?). And further, both packages are named
gnuradio-with-packages:

```
  $ nix-env -f. -qaP ".*gnuradio.*"
  gnuradio          gnuradio-3.7.7.1
  gnuradio-osmosdr  gnuradio-osmosdr-0.1.4
  gnuradio-full     gnuradio-with-packages-3.7.7.1
  gnuradio-wrapper  gnuradio-with-packages-3.7.7.1
```

Get rid of *-wrapper and rename *-full to *-with-packages, to align it
with the package name.

Now:

```
  $ nix-env -f. -qaP ".*gnuradio.*"
  gnuradio                gnuradio-3.7.7.1
  gnuradio-osmosdr        gnuradio-osmosdr-0.1.4
  gnuradio-with-packages  gnuradio-with-packages-3.7.7.1
```

And you can customize the *-with-packages variant like this:

```
  gnuradio-with-packages.override { extraPackages = [...]; }
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9181
base-commit: 6a3b25dbd3e1f3a7257bc34e97d51254392484c2
