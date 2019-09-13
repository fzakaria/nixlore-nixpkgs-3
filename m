From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `No module named 'pkg_resources'` when importing Z3
Date: Fri, 13 Sep 2019 17:38:36 +0000
Message-ID: <68606.c531327221@nixpkgs.nixlore.dev>
In-Reply-To: <68606@nixpkgs.nixlore.dev>
References: <68606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68606#issuecomment-531327221
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p python3 python3Packages.z3
```
This is *not* a supported way of working, and indeed fails often for bindings. Always use `python.withPackages` or `python.buildEnv`.
