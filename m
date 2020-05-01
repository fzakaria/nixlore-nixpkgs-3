From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [feat] composable buildGoModules deps
Date: Fri, 01 May 2020 12:35:09 +0000
Message-ID: <86465.c622370327@nixpkgs.nixlore.dev>
In-Reply-To: <86465@nixpkgs.nixlore.dev>
References: <86465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86465#issuecomment-622370327
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet another idea before compacting the tree of possibilities:
```nix
buildGoModule rec {
  src = fetchFromGitHub { };
  depsFetcher = fetchGoVendor;
  depsSha256 = "...";
}
```
Where buildGoModule takes:
```nix
{ name
# ...
, depsFetcher ? someDefaultDepsFetcher
, deps ? depsFetcher (filterAttrPrefix "deps" attrs)
, ...
} @ attrs:
implementation
```
Where `filterAttrPrefix <prefix> <attrs>` goes through an attribute set keys and selects the ones that start with the prefix, strip the prefix and lower-case the first character of the remaining key, then returns a new attribute set with just those keys.

That way it's possible to pass all the arguments as a flat attribute set. And have different parameters for each depsFetcher.
