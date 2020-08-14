From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change the order of locale archive search path
Date: Fri, 14 Aug 2020 18:55:00 +0000
Message-ID: <85823.c674224421@nixpkgs.nixlore.dev>
In-Reply-To: <85823@nixpkgs.nixlore.dev>
References: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823#issuecomment-674224421
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be better if nix bundled with full locale, not just `C`? I believe the size does increase but nix already uses a lot of disk space already (from what I heard), so it probably won't change much adding all the other locales.

Nix itself can use lots of space, but this usually comes from buildtime dependencies, that is things we need to build packages. Runtime dependencies are usually very carefully curated (of course, there are plenty of packages that aren't so optimized). This is important because you need to carry runtime dependencies with you everywhere, while buildtime dependencies are just needed on your builder. For instance, jq is 33.8M:

```
$ nix path-info -Sh nixpkgs#jq
/nix/store/bpy9adhrnf6yafcq19zvjq5ghqf0n706-jq-1.6-bin	  33.8M
```

while glibcLocales is 209.6M:

```
$ nix path-info -Sh nixpkgs#glibcLocales
/nix/store/ssk7zb76r9ydy6h6p7kzjsiqq7amcray-glibc-locales-2.31	 209.6M
```
