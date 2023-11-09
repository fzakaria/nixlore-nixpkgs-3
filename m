From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: disallow sub in requireFile
Date: Thu, 09 Nov 2023 14:23:02 +0000
Message-ID: <42637.c1803927560@nixpkgs.nixlore.dev>
In-Reply-To: <42637@nixpkgs.nixlore.dev>
References: <42637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42637#issuecomment-1803927560
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just searched for ~45 minutes looking for _the bug_ in my `nix-serve` setup. Eventually I found this issue, and a quick overlay _fixed_ the issue.


```nix
{
  pkgs = import nixpkgs {
    inherit system;
    overlays = [
      (final: prev: {
        requireFile = args: (prev.requireFile args).overrideAttrs (_: { allowSubstitutes = true; });
      })
    ];
  };
}
```

I'm strongly in favour of fixing this upstream, the current behavior is just surprising in a bad, potentially time wasting way.
