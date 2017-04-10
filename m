From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Mon, 10 Apr 2017 12:35:20 +0000
Message-ID: <24786.c292936340@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-292936340
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `shell` option has the type

```nix
types.either types.shellPackage types.path;
```

Thus in my case, I get a nix-store path which is validated by the `types.path.check` function, while without the `toString` in front of the `writeScript` function call, this is not a valid path.

I see that multiple locations have the same type with either a shellPackage or a path.  2 things we can do:
 - writeScript should add a `shellPath` attribute instead.
 - we should include the `path.check` in the `shellPackage.check` function, and get rid of all these `either` cases.
