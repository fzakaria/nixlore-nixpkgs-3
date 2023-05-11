From: "metiulekm" <metiulekm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using nerd-fonts to patch arbitrary fonts
Date: Thu, 11 May 2023 19:59:58 +0000
Message-ID: <44329.c1544597422@nixpkgs.nixlore.dev>
In-Reply-To: <44329@nixpkgs.nixlore.dev>
References: <44329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44329#issuecomment-1544597422
X-GitHub-Login: metiulekm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If somebody finds this and tries something similar, I got a solution similar to @eigengrau's working, but I needed a couple changes, most notably:
```diff
-    find -name \*.ttf -o -name \*.otf -exec nerd-font-patcher -c {} \;
+    find \( -name \*.ttf -o -name \*.otf \) -execdir nerd-font-patcher -c {} \;
```
I needed some extra parens in `find`, due to <https://superuser.com/questions/1774731/why-does-find-o-print-produce-no-output/1774734#1774734>; it seems that without it, it would only work for OTF. Also, I needed to use `-execdir` to ensure the font files would end up in the same place as the originals, otherwise fontconfig did not see them on my configuration.
