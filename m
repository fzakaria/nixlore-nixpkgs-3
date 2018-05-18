From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.developPackage: Add a defaulted provideShellEnv argument
Date: Fri, 18 May 2018 17:44:23 +0000
Message-ID: <40582.c390281356@nixpkgs.nixlore.dev>
In-Reply-To: <40582@nixpkgs.nixlore.dev>
References: <40582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40582#issuecomment-390281356
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's not quite using it, but how about `returnShellEnv`?

Note that the only reason we've run into this difficulty is that, unlike `mkDerivation`, which would require us to write something like this:

```
let drv = stdenv.mkDerivation ...; in

if stdenv.lib.inNixShell then drv.env else drv
```

`developPackage` is trying to be fancy and eliminate that `if` for us.

The "right" change, in my opinion, is to remove this fancy logic and mirror `mkDerivation`, which is more consistent and easily understood. However, that ship has sailed, and we'd break a lot of people's configurations in confusing ways if we changed it now.
