From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Mon, 15 Apr 2019 10:38:46 +0000
Message-ID: <58960.c483200091@nixpkgs.nixlore.dev>
In-Reply-To: <58960@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#issuecomment-483200091
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good. The fish completions reference gfind instead of find so I made this change and then they worked:

```
  prePatch = ''
    sed -i 's|gfind|find|' crumbs-completion.fish
  '';
```
and in the postInstall
```
-    cp $src/crumbs-completion.bash $out/share/bash-completion/completions/crumbs
-    cp $src/crumbs-completion.fish $out/share/fish/vendor_completions.d/crumbs.fish
+    cp crumbs-completion.bash $out/share/bash-completion/completions/crumbs
+    cp crumbs-completion.fish $out/share/fish/vendor_completions.d/crumbs.fish
```
