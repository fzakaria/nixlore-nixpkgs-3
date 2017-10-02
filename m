From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gogs: avoid creating symlinks each run
Date: Mon, 02 Oct 2017 20:48:15 +0000
Message-ID: <30030.c333660368@nixpkgs.nixlore.dev>
In-Reply-To: <30030@nixpkgs.nixlore.dev>
References: <30030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30030#issuecomment-333660368
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for figuring this out! But @knedlsepp is right, we should better patch gogs like this:
```
+++ pkg/setting/setting.go
- StaticRootPath = sec.Key("STATIC_ROOT_PATH").MustString(workDir)
+ StaticRootPath = sec.Key("STATIC_ROOT_PATH").MustString("@data@")
```
and then run
```
substituteInPlace pkg/setting/setting.go --subst-var data
```
