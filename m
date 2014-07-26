From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Set cabundle in configure. Closes #3382
Date: Sat, 26 Jul 2014 22:24:48 +0000
Message-ID: <3384.c50250321@nixpkgs.nixlore.dev>
In-Reply-To: <3384@nixpkgs.nixlore.dev>
References: <3384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3384#issuecomment-50250321
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevinburke 

```
git clone https://github.com/NixOS/nixpkgs/
cd nixpkgs
git checkout -b curl `cat ~/.nix-defexpr/channels/nixpkgs/.git-revision`
curl "https://github.com/NixOS/nixpkgs/pull/3384.patch" | git am
nix-env -f . -iA curl
curl https://www.google.com
```

With the above commands I've adapted to something like this: https://nixos.org/wiki/Create_and_debug_nix_packages

Maybe worth adding to the wiki for nixpkgs-only installations.
