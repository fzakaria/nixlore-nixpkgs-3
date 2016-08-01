From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Mon, 01 Aug 2016 10:24:12 +0000
Message-ID: <16752.c236544480@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-236544480
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe:

> `nix-env -f . -i android-studio` can't find the package, resulting in error: selector ‘android-studio’ matches no derivations. This is not new, master has the same problem.

It works here (master, 5fbe282abd4d1f79bfa0963c37896c05e3e4c8e5):

```
$ nix-env -f . -i android-studio
installing ‘android-studio-2.1.2.0’
these derivations will be built:
  /nix/store/ry8cpv62slny6fvq9s2qz1x8v4r9a61l-sysimg-armeabi-v7a-23.drv
  /nix/store/46pq0nn9fgkjigxz1l3d86cp7wwmq6p1-android-sdk-25.1.7.drv
  /nix/store/1zcdmdg30y9xkca9jzyp4rv50iawq5bg-android-studio-2.1.2.0.drv
```

> The override as described in the comment doesn't work anymore.

That override is for `idea.android-studio` but the current PR uses `android-studio`. When overriding the correct attrpath, it works fine here.
