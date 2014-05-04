From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Sun, 04 May 2014 10:56:13 +0000
Message-ID: <2450.c42130139@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-42130139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative, we can set `GTK_EXE_PREFIX` to the output of:

```
  gtk-runtime = buildEnv {
    name = "gtk-runtime";

    paths = [
      gtk2 gtk3 fcitx
     # and other modules like theme engine..
    ];

    postBuild = ''
      export GTK_EXE_PREFIX=$out
      rm $out/lib/gtk-2.0/2.10.0/immodules.cache # should done in gtk2
      $out/bin/gtk-query-immodules-2.0 > $out/lib/gtk-2.0/2.10.0/immodules.cache
      $out/bin/gtk-query-immodules-3.0 > $out/lib/gtk-3.0/3.0.0/immodules.cache
    '';

    ignoreCollisions = true;
  };
```

Then, both gtk2 and gtk3 will pickup the input methods.
