From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question: How to specify fileSystems.X where X = an element of a list
Date: Fri, 10 Aug 2018 00:25:54 +0000
Message-ID: <17088.c411938582@nixpkgs.nixlore.dev>
In-Reply-To: <17088@nixpkgs.nixlore.dev>
References: <17088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17088#issuecomment-411938582
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is easily achievable like this:
```nix
fileSystems = genAttrs [ "/" "/foo" ] (x: {
  device = x;
  options = [];
});
```

or 

```nix
fileSystems = map (x: {
  mountPoint = x;
  device = x;
  options = [];
}) [ "/" "/foo" ];
```

The first generates an attrset, the second one a list, both of which can be assigned to fileSystems. In the former case it just uses the attribute names as the `mountPoint` by default. See https://github.com/NixOS/nixpkgs/blob/67b9a11fb1103909f6b85170faab9aab2bccd9cd/nixos/modules/tasks/filesystems.nix#L62 and https://github.com/NixOS/nixpkgs/blob/67b9a11fb1103909f6b85170faab9aab2bccd9cd/nixos/modules/tasks/filesystems.nix#L162 (loaOf = listOrAttributeSet)
