From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update stripHash documentation
Date: Wed, 22 Jun 2016 21:08:01 +0000
Message-ID: <16398.c227877238@nixpkgs.nixlore.dev>
In-Reply-To: <16398@nixpkgs.nixlore.dev>
References: <16398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16398#issuecomment-227877238
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to the current implementation: https://github.com/NixOS/nixpkgs/blob/7a5b85cdda7d619ec81de124e601e2333084dce4/pkgs/stdenv/generic/setup.sh#L487-L494

I'd rather we fix that weird implementation to something like:

``` sh
stripHash() {
   basename "$1" | sed 's/^[a-z0-9]\{32\}-//' 
}
```

Then you can just use the output like `name=$(stripHash /nix/store/...-coreutils-8.4)`.
