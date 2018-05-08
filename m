From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Pure nixos-rebuild mode that ignores current system state.
Date: Tue, 08 May 2018 11:56:24 +0000
Message-ID: <40066.c387378326@nixpkgs.nixlore.dev>
In-Reply-To: <40066@nixpkgs.nixlore.dev>
References: <40066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40066#issuecomment-387378326
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra This approach works, there just is some extra work to do when it comes to deploying and activating. The --target-host and --build-host options of nixos-rebuild are super nice. nixos-rebuild also does some tricks around rebuilding nix, though in practice maybe that doesn't matter much, you would know better.

Another passing (and probably bad) thought , if there was a signed database of human readable tags to fixed outputs and urls that nix can fetch perhaps something like:

```
builtins.fetchNixpkgs {
  version = "18.03.132268"; // Query some nixos.org database
}
```


would work (though I think special casing is bad) to get around ugly manual hash updating.
