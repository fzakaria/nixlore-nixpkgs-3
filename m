From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passthru.updateScript is a little hard to use
Date: Sat, 01 Jun 2019 21:10:21 +0000
Message-ID: <61935.c497977850@nixpkgs.nixlore.dev>
In-Reply-To: <61935@nixpkgs.nixlore.dev>
References: <61935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61935#issuecomment-497977850
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another itch is the way we use nix-shell shebangs in a lot of the updater scripts - the nix-shell invoked there might use another `<nixpkgs>`.

In my case, I ended up with an `update-source-version` that didn't know how to parse nix 2.0-style hash output, resulting in
```
sha256 = "  got:    sha256:…";
```
lines.

I guess we should add some documentation/examples about how things should be used, and update the existing scripts to honor these recommendations.
