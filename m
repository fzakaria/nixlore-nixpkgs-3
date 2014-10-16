From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx not detecting the fcitx-anthy plugin
Date: Thu, 16 Oct 2014 05:14:50 +0000
Message-ID: <4550.c59315001@nixpkgs.nixlore.dev>
In-Reply-To: <4550@nixpkgs.nixlore.dev>
References: <4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4550#issuecomment-59315001
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the problem might be the following line:

```
1.  Addon Config Dir:

    Found fcitx addon config directory: `/nix/store/105x7rxh6ws6qbp8vj6zh9psdjnqsfcy-fcitx-4.2.8.5/share/fcitx/addon`.
```

The anthy addon will not be here, so fcitx will not be able to find it.
