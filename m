From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: add package
Date: Wed, 26 Nov 2014 21:36:58 +0000
Message-ID: <5138.c64714115@nixpkgs.nixlore.dev>
In-Reply-To: <5138@nixpkgs.nixlore.dev>
References: <5138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5138#issuecomment-64714115
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, http://xmonad.org/xmonad-docs/xmonad-contrib/src/XMonad-Hooks-EwmhDesktops.html says that `ewmh` sets WM name. For other poor souls with this problem: instead of

```
config = ewmh $ sourceConfig { .... }
```

do

```
config = s { ... }
  where s = ewmh sourceConfig
```

and don't forget to call `s`'s startupHook before yours for `ewmh` to work.
