From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build cache is somehow invalidated when using a GitHub channel link
Date: Tue, 13 Dec 2016 17:55:03 +0000
Message-ID: <21124.c266811531@nixpkgs.nixlore.dev>
In-Reply-To: <21124@nixpkgs.nixlore.dev>
References: <21124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21124#issuecomment-266811531
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case: if you want to locate the point of divergence yourself, it is useful to know about
```
nix-instantiate '<nixpkgs>' -A hello | xargs nix-store -q --graph  | dot -T svg > nix.svg
```
