From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.xml2rfc: 2.18.0 -> 2.27.1 (and dependency updates)
Date: Wed, 25 Sep 2019 10:49:02 +0000
Message-ID: <68802.c534965334@nixpkgs.nixlore.dev>
In-Reply-To: <68802@nixpkgs.nixlore.dev>
References: <68802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68802#issuecomment-534965334
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin Can you please explain your fix?
```diff
-  # ignore failing test cases
+  # excluded test needs the Ahem font
   checkPhase = ''
     runHook preCheck
-    pytest -k 'not test_table_vertical_align and not test_text_overflow_ellipsis and not test_text_overflow_clip'
+    pytest -k 'not test_font_stretch'
     runHook postCheck
   '';

```

Are the other tests succeeding for you?
On my machine `test_font_stretch` doesn't fail, but the others do.
