From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: no matching package named `env_logger`
Date: Thu, 10 Aug 2017 21:18:19 +0000
Message-ID: <26555.c321676083@nixpkgs.nixlore.dev>
In-Reply-To: <26555@nixpkgs.nixlore.dev>
References: <26555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26555#issuecomment-321676083
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are trying to pull in a dependency version that `rustRegistry` doesn't have:

```
location searched: registry file:///nix/store/lajpclh3f92gn8d05yh0krl8hky71sq9-rustRegistry-2017-05-15-c73d61e
version required: = 0.4.3
versions found: 0.4.2, 0.4.1, 0.4.0, ...
```

Either update your [`rust-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/rust-packages.nix#L15) or downgrade your dependency version.

Lots of things are happening in the rust section now, see #23282 and #24991.
