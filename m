From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Sun, 03 May 2020 22:19:06 +0000
Message-ID: <84826.c623191463@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-623191463
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding software heritage and hashed mirrors, the only thing that's truly necessary is to avoid `outputHashMode = recursive`, which is not compatible at all with any type of mirroring, and relies on the build tools to produce the src directory (instead of a simple fetch).  

For the Rust platform, for instance, you merely need this single tarball to build ripgrep:

```console
$ nix-build -A ripgrep.cargoDeps
/nix/store/q7wr64657jx4dp6b2zq05vsxg0vvlp85-ripgrep-12.0.1-vendor.tar.gz

$ ls -lh /nix/store/q7wr64657jx4dp6b2zq05vsxg0vvlp85-ripgrep-12.0.1-vendor.tar.gz
-r--r--r-- 2 root root 16M Dec 31  1969 /nix/store/q7wr64657jx4dp6b2zq05vsxg0vvlp85-ripgrep-12.0.1-vendor.tar.gz
```
Producing it requires a full Cargo setup and your Cargo.lock file, but once you've done it you can stick it on a hashed mirror or the software heritage and future builders/installers never need to hit the internet or execute cargo at all.  This is ideal, since cargo itself does some direct internet access to find the repo metadata.  

I'd like to do the same with Bazel, since mirroring src packages for it is a nightmare otherwise.  Go is much less of a problem because it's simpler and the goproxy hooks already "just work", but it might not be unreasonable to do there.

---

A related consideration is that upstream Go/Rust ecosystems are heavily leaning on static linkage with lockfiles for library dependencies.  If we decide we want a consistent distribution approach for library versions, we're swimming against the current here.

In the case of Rust there's potentially something to be gained here, since the compilation is slow and CPU/RAM intensive; but in the case of Go the builds are so fast already that the simple solution of duplicating compilation of libraries seems like a non-issue.
