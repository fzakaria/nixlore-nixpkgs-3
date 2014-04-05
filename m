From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.DBDPg: Not possible to override PostgreSQL version
Date: Sat, 05 Apr 2014 21:37:11 +0000
Message-ID: <1102.c39651574@nixpkgs.nixlore.dev>
In-Reply-To: <1102@nixpkgs.nixlore.dev>
References: <1102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1102#issuecomment-39651574
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, something like `perlPackageOverrides = (p: { DBDPg = DBDPg.override { postgresql = pkgs.postgresql91' })`

Alternatively, you could _globally_ override postgres, so instead of setting `perlPackageOverrides` you could just do `packageOverrides = p: { postgresql = p.postgresql91; }`
