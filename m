From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kexec-tools arch purity problem
Date: Tue, 25 Jun 2019 21:17:11 +0000
Message-ID: <56290.c505626264@nixpkgs.nixlore.dev>
In-Reply-To: <56290@nixpkgs.nixlore.dev>
References: <56290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56290#issuecomment-505626264
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there's a diff between master and release-19.03

```
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [ buildPackages.stdenv.cc ];
```
