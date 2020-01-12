From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: dont warn loaOf for home-manager namespace
Date: Sun, 12 Jan 2020 21:03:53 +0000
Message-ID: <77575.c573456990@nixpkgs.nixlore.dev>
In-Reply-To: <77575@nixpkgs.nixlore.dev>
References: <77575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77575#issuecomment-573456990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They can create their own `loaOf` fork something like this:

```nix
elemType: types.loaOf elemType // {
  merge = /* copy of our merge with attrNames replaced */;
}
```

However, I wonder if we should expose the merge function parametrizable by the `attrNames`, so that they could just do:


```nix
elemType: let
  origType = types.loaOf elemType;
in origType // {
  merge = origType._mergeWithAttrNames [
    /* home-manager attrNames */
  ];
}
```

cc @rycee
