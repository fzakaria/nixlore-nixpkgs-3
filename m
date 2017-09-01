From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: Remove redundant hardening
Date: Fri, 01 Sep 2017 00:21:52 +0000
Message-ID: <28555.c326454105@nixpkgs.nixlore.dev>
In-Reply-To: <28555@nixpkgs.nixlore.dev>
References: <28555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28555#issuecomment-326454105
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`busybox` is subject to exactly this problem with its
```
hardeningDisable = [ "format" ] ++ lib.optional enableStatic [ "fortify" ];
```
that evaluates to `[ "format" [ "fortify" ] ]`.
