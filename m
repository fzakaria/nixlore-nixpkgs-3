From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Clean up & update samba things
Date: Tue, 31 Mar 2020 05:06:28 +0000
Message-ID: <83832.c606402317@nixpkgs.nixlore.dev>
In-Reply-To: <83832@nixpkgs.nixlore.dev>
References: <83832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83832#issuecomment-606402317
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin ldb still does not build but it is still an improvement:

```
Checking for system tdb (>=1.4.3)                                                 : yes
ERROR: Python module pytdb of version 1.4.3 not found, and bundling disabled
```

I saw the same error on Linux when `python3` was after `wafHook` in `nativeBuildnputs`, which I fixed by swapping the order. Unfortunately, that does not seem to be enough for Darwin. I even tried overriding the `wafHook`’s `python2` with `null` without success.
