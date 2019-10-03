From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.7.0 -> 1.8.1
Date: Thu, 03 Oct 2019 04:48:51 +0000
Message-ID: <70303.r296640576@nixpkgs.nixlore.dev>
In-Reply-To: <70303@nixpkgs.nixlore.dev>
References: <70303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70303#pullrequestreview-296640576
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable works
double wrapped (but 1 is python app, and other is GApp + Qt wrap, which is expected)

```
[4 built, 43 copied (133.3 MiB), 33.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70303
1 package were build:
qutebrowser
```
although the closure size is a little on the big size, i know it exports gtk + qt, but.... jesus
```
$ nix path-info -Sh ./results/qutebrowser
/nix/store/d8yq7265z13iihj1g58zkmsiwyh0b14b-qutebrowser-1.8.1      1.6G
```
but I don't consider it a regression, as master is also very large:
```
$ nix path-info -Sh ./result
/nix/store/mn89yl08x3s1gr4n7ffzm2asinzf8kxw-qutebrowser-1.7.0      1.6G
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
