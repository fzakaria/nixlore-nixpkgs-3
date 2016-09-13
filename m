From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre segfault on start on master
Date: Tue, 13 Sep 2016 08:24:02 +0000
Message-ID: <18535.c246610661@nixpkgs.nixlore.dev>
In-Reply-To: <18535@nixpkgs.nixlore.dev>
References: <18535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18535#issuecomment-246610661
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is not pure? Using nix-shell (with only calibre as a dependency)

```
nix-shell --run calibre
```

segfault. But the following does work

```
nix-shell --pure --run calibre
```

Hope this helps
