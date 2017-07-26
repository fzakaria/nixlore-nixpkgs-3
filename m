From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 21:10:42 +0000
Message-ID: <27657.c318183829@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318183829
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Good idea! Done.

@nh2 I have removed the piece of `allParams` loop that was quadratic in the number of parameters:
```
-            rest=("${rest[@]}" "$p")
+            rest+=("$p")
```
This shoud take care of the last 1/3 second you observed in https://github.com/NixOS/nixpkgs/issues/27609#issuecomment-318050840
