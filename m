From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gmic & gmic-qt: update & clean-up
Date: Sat, 07 Sep 2019 12:41:23 +0000
Message-ID: <68257.c529104865@nixpkgs.nixlore.dev>
In-Reply-To: <68257@nixpkgs.nixlore.dev>
References: <68257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68257#issuecomment-529104865
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the following crash

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

/nix/store/3hjsnk4k4mjhbimiq5nk828fnr9v5jxn-gimp-with-plugins-2.10.12/lib/gimp/2.0/plug-ins/gmic_gimp_qt: fatal error: Aborted
```

when I try click “G'Mic-Qt…” in GIMP’s (`gimp-with-plugins` package) “Filters” menu, even though we use `mkDerivation` provided by `libsForQt5.callPackage`.

**Edit:** it is installed into lib directory so it had to be wrapped manually.
