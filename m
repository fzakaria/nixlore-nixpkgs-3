From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Validate meta.outputsToInstall
Date: Tue, 18 Sep 2018 14:14:27 +0000
Message-ID: <46834.c422410295@nixpkgs.nixlore.dev>
In-Reply-To: <46834@nixpkgs.nixlore.dev>
References: <46834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46834#issuecomment-422410295
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think at +.3s it should be only run if checkMeta is set to true:

```
-    in builtins.length missingOutputs > 0;
+    in if shouldCheckMeta
+       then builtins.length missingOutputs > 0
+       else false;
```

but wouldn't mind leaving it on always if you think that is better.
