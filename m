From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix the build on Darwin
Date: Sat, 21 May 2016 20:47:40 +0000
Message-ID: <10934.c220799478@nixpkgs.nixlore.dev>
In-Reply-To: <10934@nixpkgs.nixlore.dev>
References: <10934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10934#issuecomment-220799478
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley: I tried to merge it, but it appears the packages have been updated to newer versions in the meantime.

I think the only useful bit remaining in this PR is this part from dpkg:

```
+     (stdenv.lib.optionalString stdenv.isDarwin "--disable-linker-optimisations")
+     (stdenv.lib.optionalString stdenv.isDarwin "--disable-start-stop-daemon")
```

(Although I don't know how important that part is.)

Please have a look and either rebase/close/open new PR.
