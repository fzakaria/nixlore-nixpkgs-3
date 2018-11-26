From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.31.1 -> 3.31.2
Date: Mon, 26 Nov 2018 19:59:09 +0000
Message-ID: <51074.c441777033@nixpkgs.nixlore.dev>
In-Reply-To: <51074@nixpkgs.nixlore.dev>
References: <51074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51074#issuecomment-441777033
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Found duplicated packages in closure for dependency 'tornado':
  tornado 4.5.3 (/nix/store/kmfa8k4pdslpqrwhjdv7m09ixfkrryr5-python2.7-tornado-4.5.3/lib/python2.7/site-packages)
  tornado 5.1 (/nix/store/865yhm74nfj4cr7kpzfqjgzpsbg3c720-python2.7-tornado-5.1/lib/python2.7/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```

`Mopidy` is using [`tornado_4`](https://github.com/NixOS/nixpkgs/blob/5087dcf24759bf16fd3a7b1330b079d72404d7be/pkgs/applications/audio/mopidy/default.nix#L24) and we don't need to specify it here because it's propagated by mopidy.
