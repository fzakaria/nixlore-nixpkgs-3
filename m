From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypoppler: init at 0.12.2
Date: Thu, 29 Sep 2016 12:52:05 +0000
Message-ID: <19078.c250456945@nixpkgs.nixlore.dev>
In-Reply-To: <19078@nixpkgs.nixlore.dev>
References: <19078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19078#issuecomment-250456945
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIX_CFLAGS_COMPILE was needed.
However, now we get

```
poppler.c: In function 'py_poppler_add_constants':
poppler.c:4504:53: error: 'POPPLER_TYPE_ORIENTATION' undeclared (first use in this function)
   pyg_enum_add(module, "Orientation", strip_prefix, POPPLER_TYPE_ORIENTATION);
                                                     ^
poppler.c:4504:53: note: each undeclared identifier is reported only once for each function it appears in
error: command 'gcc' failed with exit status 1
```
