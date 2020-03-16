From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2020.2 -> 2020.3
Date: Mon, 16 Mar 2020 03:07:08 +0000
Message-ID: <82698.r374889536@nixpkgs.nixlore.dev>
In-Reply-To: <82698@nixpkgs.nixlore.dev>
References: <82698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82698#pullrequestreview-374889536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks Jeff for checking. The gnome-builder failure looks unrelated and hopefully will be fixed by #81626.

```ShellSession
$ env TEST_SKIP_CLEANUP=1 OT_TESTS_DEBUG=1 nix run -f . gnome-desktop-testing ostree -c gnome-desktop-testing-runner -d $(nix-build -A ostree.installedTests --no-out-link)/share -t 1800
[…]
SUMMARY: total=109; passed=109; skipped=0; failed=0; user=141.0s; system=74.5s; maxrss=115880
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
