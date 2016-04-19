From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt4.8: darwin compatibility
Date: Tue, 19 Apr 2016 13:58:34 +0000
Message-ID: <14705.c211932993@nixpkgs.nixlore.dev>
In-Reply-To: <14705@nixpkgs.nixlore.dev>
References: <14705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14705#issuecomment-211932993
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change incurs a rebuild of a lot of things on non-darwin platforms (see e.g. the travis log). I think this is a waste and not necessary. You can change the line

```
      ${optionalString stdenv.isDarwin "-platform unsupported/macx-clang-libc++"}
```

into something like

```
    '' + optionalString stdenv.isDarwin ''
      -platform unsupported/macx-clang-libc++
```

This will have the same effect on darwin and let the original derivation unchanged on non-darwin.

Otherwise, this looks good to me.
