From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't download cache info from cache.nixos.org
Date: Tue, 16 Dec 2014 01:37:44 +0000
Message-ID: <5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5349
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running nix-build on a fedora 20 machine (i.e not nixos), I see a warning:

```
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/nix-cache-info’ (Curl error 60)
```

I was also hit by #5335, which then stopped it from building at all. I have since installed `nscd` as a workaround, which fixes the problem when building from sources, but still gives me the above error. So now I can run `nix-build`, it's just very slow because I don't get to use binary caches.

Adding `--option binary-caches http://hydra.nixos.org` helps a little (i.e it supplies a small number of prebuilt binaries that I need), but I'm still having to build way more stuff than I'd expect.

The cache.nixos.org URL is downloading fine in my system chrome & curl, so I'm guessing maybe it's a https certificate issue?

I have run `nix-channel --update` to get the latest nixpkgs-unstable, and my nix version (according to `nix-env --version`) is 1.7.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5349
