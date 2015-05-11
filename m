From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 7.8.0 -> 7.9.0
Date: Mon, 11 May 2015 09:54:07 +0000
Message-ID: <7801.c100840487@nixpkgs.nixlore.dev>
In-Reply-To: <7801@nixpkgs.nixlore.dev>
References: <7801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7801#issuecomment-100840487
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a matter of fact, the assertion currently fails:

```
> nix-build -A mkvtoolnix-cli
error: assertion failed at "/home/koral/nixpkgs/pkgs/applications/video/mkvtoolnix/default.nix":15:1
```

`legacyGUI` is `true` by default, thus it requires `withGUI` to be `true` as well, which doesn't hold for `mkvtoolnix-cli`.
