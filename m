From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Thu, 21 May 2020 07:00:31 +0000
Message-ID: <86967.c631920885@nixpkgs.nixlore.dev>
In-Reply-To: <86967@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#issuecomment-631920885
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this feels somewhat fragile. I'd rather the paths were normalised, but I'm not sure how that would be done. The following seems less likely to break:

```nix
# Check whenever `b` depends on `a` as a fileSystem
fsBefore = a: b:
  let
    # normalizePath should also remove duplicate slashes, etc
    # Note that we're assuming that the path is a directory (because only
    # directories should have a trailing slash). This isn't always the case,
    # but it shouldn't cause any issues.
    normalizePath = path: "${path}${optionalString (!(hasSuffix "/" path)) "/"}";
    normalize = mount: mount // { device = normalizePath mount.device;
                                  mountPoint = normalizePath mount.mountPoint;
                                  depends = map normalizePath mount.depends;
                                };

    a' = normalize a;
    b' = normalize b;

  in hasPrefix a'.mountPoint b'.device
  || hasPrefix a'.mountPoint b'.mountPoint
  || any (dependency: hasPrefix a'.mountPoint dependency) b'.depends;
```

but I'm not sure if this it the right place to be normalising the paths.
