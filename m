From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dockerTools: remove "tarballs" attribute
Date: Mon, 11 Apr 2016 06:47:17 +0000
Message-ID: <14588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14588
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    dockerTools: remove tarballs functionality

    I think the intention of this functionality was to provide a simple
    alternative to the "runAsRoot" and "contents" attributes.

    The implementation caused very slow builds of Docker images. Almost all
    of the build time was spent in IO for tar, due to tarballs being
    created, immediately extracted, then recreated. I had 30 minute builds
    on some of my images which are now down to less than 2 minutes. A couple
    of other users on #nix IRC have observed similar improvements.

    The implementation also mutated the produced Docker layers without
    changing their hashes. Using non-empty tarballs would produce images
    which got cached incorrectly in Docker.

    I have a commit which just fixes the performance problem but I opted to
    completely remove the tarball feature after I found out that it didn't
    correctly implement the Docker Image Specification due to the broken
    hashing.
```

```
    dockerTools: use pigz for final image tar

    Saves a few seconds on large images.
```

These commits came from trying to use the Docker build-support at work. My team members were annoyed at the build times, which they observed spent on IO and almost entirely in tar.

@manveru can confirm the huge improvements to build speed.

@lethalman let me know if these commits make sense. I think we can support the tarballs feature in the future but it needs to be implemented carefully due to the performance and caching impact.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14588
base-commit: 052b9ec3b5362de40e66736cf688ff4843b12e5d
