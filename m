From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Mon, 18 May 2020 16:40:18 +0000
Message-ID: <84117.c630302460@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-630302460
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstreaming is always good. Edit: Apparently, it there is a PR: https://github.com/unicorn-engine/unicorn/pull/841

You can do something like

```nix
(unicorn.overrideAttrs (attrs: {
  patches = (attrs.patches or []) ++ [
    # https://github.com/unicorn-engine/unicorn/pull/841
    (fetchpatch {
      url = "https://github.com/yuzu-emu/unicorn/commit/73f45735354396766a4bfb26d0b96b06e5cf31b2.patch";
      sha256 = "0000000000000000000000000000000000000000000000000000000000000000";
    })
  ];
}))
```
