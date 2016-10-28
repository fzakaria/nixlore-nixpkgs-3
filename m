From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Fri, 28 Oct 2016 16:22:55 +0000
Message-ID: <19940.c256964732@nixpkgs.nixlore.dev>
In-Reply-To: <19940@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#issuecomment-256964732
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for CCing me, @Ericson2314!  I approve of this pull request for the reasons that @Ericson2314  listed and also because it gets rid of the mutually recursive imports between `top-level/default.nix` and `top-level/stdenv.nix`, and it gets rid of the misleading names `self` and `super` in `top-level/stdenv.nix`.

As far as I can tell, the pull request is good to merge right now, except for what I think is a minor regression.  It looks like you are forgetting to pass `noSysDirs` to `top-level/stdenv.nix` when you import it in `top-level/default.nix`.  Perhaps you should make the arguments to `stdenv.nix` like this so that nothing is forgotten in the future?

```
args // { inherit mkPackages lib; }
```

I also have some comments that I think would improve the pull request but shouldn't prevent it from being merged:

I think that `top-level/stdenv.nix` doesn't need both `pkgs` and `mkPackages` arguments.  The one place where it uses `pkgs` can be replaced by `mkPackages {}`, which should be totally equivalent.

This is just my personal taste, but I think the 9-line comment in `top-level/default.nix` for a one-line function is excessive.  Since the comment is entirely about comparing the old design to the new design and justifying why the new design is OK, I would move all of it to a commit message.
