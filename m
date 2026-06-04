From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cifs-utils mount.cifs fails if using kerberos auth
Date: Thu, 04 Jun 2026 10:50:17 +0000
Message-ID: <34638.c4621441502@nixpkgs.nixlore.dev>
In-Reply-To: <34638@nixpkgs.nixlore.dev>
References: <34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-4621441502
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't yet understand why another directory for cifs-utils is created...

Looks like https://github.com/nixos/nixpkgs/commit/377c92a9acf7762806aafe7d7be1386713f7d605. `"${lib.getBin pkgs.cifs-utils}/bin/cifs.upcall"` or `lib.getExe' pkgs.cifs-utils "cifs.upcall"` should work (and fall back to ".out" if cifs-utils was not split, so it works both before and after that change).
