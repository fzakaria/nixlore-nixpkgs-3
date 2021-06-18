From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Fri, 18 Jun 2021 06:25:24 +0000
Message-ID: <86967.c863790263@nixpkgs.nixlore.dev>
In-Reply-To: <86967@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#issuecomment-863790263
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa I guess we could just add `toString` to `path` to convert `null` to `""`? or we could do this:
```nix
    let
      getDevice fs =
        if fs.device != null then
          fs.device
        else if fs.label != null then
          "/dev/disk/by-label/${fs.label}"
        else
          ""; # This will be caught when building the fstab, and we'd rather throw there

      normalisePath = path: "${path}${optionalString (!(hasSuffix "/" path)) "/"}";
      normalise = mount: mount // { device = normalisePath (getDevice mount);
                                    mountPoint = normalisePath mount.mountPoint;
                                    depends = map normalisePath mount.depends;
                                  };
```

This would have the advantage of having "more correct" semantics, although it's a little more complex.
