From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchBower: fold arg in all-packages into the nix file
Date: Mon, 08 May 2017 13:30:35 +0000
Message-ID: <21906.c299867195@nixpkgs.nixlore.dev>
In-Reply-To: <21906@nixpkgs.nixlore.dev>
References: <21906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21906#issuecomment-299867195
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reason to prefer the variant with explictly passing the argument in `all-packages.nix` instead of passing the set is that it makes overriding easier. Compare:

```
fetchBower.override {
  bower2nix = ...
}
```

to

```
fetchBower.override (old: {
  nodePackages = old.nodePackages // {
    bower2nix = ...
  };
})
```

Although the second variant is probably better if you need a "transitive" override, where all the other packages taken from `nodePackages` by `fetchBower` use the new `bower2nix` as well.
