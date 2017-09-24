From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GDM fixes
Date: Sun, 24 Sep 2017 15:17:49 +0000
Message-ID: <29697.c331716675@nixpkgs.nixlore.dev>
In-Reply-To: <29697@nixpkgs.nixlore.dev>
References: <29697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29697#issuecomment-331716675
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm you might want to be explicit about `true` and `false` because `toString` behaves as follows:

```
nix-repl> toString true
"1"
```

i.e.

```diff
[daemon]
-      WaylandEnable=${toString cfg.gdm.wayland}
+      WaylandEnable=${if cfg.gdm.wayland then "true" else "false"}
       ${optionalString cfg.gdm.autoLogin.enable (
```
