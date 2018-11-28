From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Wed, 28 Nov 2018 20:49:19 +0000
Message-ID: <51025.c442599427@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-442599427
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might be able to avoid this with:

```
chmod -R u+w $out/nixos || true
```

But it makes me wonder if the Git repo has a dangling symlink somewhere? Hopefully we can get some tests added to avoid this.
