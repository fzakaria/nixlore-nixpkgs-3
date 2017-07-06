From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator broken on nixos-unstable
Date: Thu, 06 Jul 2017 13:49:39 +0000
Message-ID: <27148.c313401573@nixpkgs.nixlore.dev>
In-Reply-To: <27148@nixpkgs.nixlore.dev>
References: <27148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27148#issuecomment-313401573
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it only for me?

I am able to reproduce the issue.

>     nix-shell -p qtcreator qt5.full gnumake gcc --command qtcreator

**Fix**: add `qt5.qtbase` to package list:

```
nix-shell -p qtcreator qt5.full qt5.qtbase gnumake gcc --command qtcreator
```

With that the project compiles and runs.

Probably `qt5.full` used to contain `qt5.qtbase` and does not anymore.
