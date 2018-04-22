From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: haskell: allow overriding all package sets at once
Date: Sun, 22 Apr 2018 08:45:59 +0000
Message-ID: <39309.c383365540@nixpkgs.nixlore.dev>
In-Reply-To: <39309@nixpkgs.nixlore.dev>
References: <39309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39309#issuecomment-383365540
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I switched to `packageOverrides`.

In the first version I wrote I used `haskell.packages.overrides` which looks the most consistent. However setting that is a bit more involved than setting `packageOverrides`:

```nix
{  
  haskell = previous.haskell // {
    packages = previous.haskell.packages // {
      overrides = self: super: {};
    };
  };
}
```

versus:

```nix
{  
  haskell = previous.haskell // {
    packageOverrides = self: super: {};
  };
}
```

Although when I look at it again it's not that much more involved. Which one do you like better?
