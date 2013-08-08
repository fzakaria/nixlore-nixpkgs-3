From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-4.8.1 build failure on stdenv-updates.
Date: Thu, 08 Aug 2013 23:29:30 +0000
Message-ID: <778.c22365979@nixpkgs.nixlore.dev>
In-Reply-To: <778@nixpkgs.nixlore.dev>
References: <778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/778#issuecomment-22365979
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently bulding with the following patch:

```
     ${if enablePlugin then "--enable-plugin" else "--disable-plugin"}
-    ${if ppl != null then "--with-ppl=${ppl} --disable-ppl-version-check" else ""}
+    ${if ppl != null then "--with-ppl=${ppl} --disable-ppl-version-check --with-host-libstdcxx=-lstdc++" else ""}
     ${optionalString (isl != null) "--with-isl=${isl}"}
```

I'll see how that ends up.
