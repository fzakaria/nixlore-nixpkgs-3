From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Fri, 12 Aug 2016 17:40:18 +0000
Message-ID: <17254.c239511844@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-239511844
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm sorry for the delay.

> So the main question is: do we want to have an advanced godeps like function in nix at the end?
> In my view go2nix should do the heavy lifting and resolve aliases to keep the nix code simple. It can take dependencies from the GOPATH or from existing manifest like `Godeps.json` or `vendor/vendor.json`.

If you can just convert the existing JSON data structures to NIXON and replace the `importJSON` with `import`it's probably enough. If you want forward and backward-compatibility I would also wrap that NIXON with another layer so that a schema version can be specified. Eg:

``` nix
{
  version = 1;
  srcs = [ # the usual
  ];
}
```
