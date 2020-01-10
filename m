From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broot: 0.10.2 -> 0.11.8
Date: Fri, 10 Jan 2020 17:35:02 +0000
Message-ID: <77415.c573131951@nixpkgs.nixlore.dev>
In-Reply-To: <77415@nixpkgs.nixlore.dev>
References: <77415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77415#issuecomment-573131951
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 0.11.5 is out already :)

Gah.  I'll bump this then.
___
Before that, @teh (or anybody with input), what about something like this? 
``` diff
+  postPatch = ''
+    substituteInPlace src/verb_store.rs \
+      --replace '/bin/cp' "${coreutils}/bin/cp" \
+      --replace '/bin/mkdir' "${coreutils}/bin/mkdir" \
+      --replace '/bin/mv' "${coreutils}/bin/mv" \
+      --replace '/bin/rm' "${coreutils}/bin/rm"
+  '';
```

There are hardlinks in the docs as well, but I don't know if we need to worry about those.
