From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Sat, 25 May 2019 21:10:15 +0000
Message-ID: <61760.c495948750@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495948750
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that you've set:

```
      sha256 = null;
      outputHashAlgo = null;
```

, thereby making `deps` derivation non-fixed-output. There are two types of derivations in Nix:

* Usual ones, which are fully sandboxed and don't have Internet access for ensuring determinism;
* Fixed output ones, which are verified against checksums but are not sandboxed. `fetchurl` is an example of it -- it can download files precisely because it has a checksum.

Instead of setting these to `null` we need to find and fix the source of nondeterminism so that checksums will be accurate. This is how Nix enforces deterministic builds.
