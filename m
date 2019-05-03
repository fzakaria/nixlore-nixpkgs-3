From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_testing.perf (5.1.0-rc7) fails to compile
Date: Fri, 03 May 2019 20:07:05 +0000
Message-ID: <60891.c489223866@nixpkgs.nixlore.dev>
In-Reply-To: <60891@nixpkgs.nixlore.dev>
References: <60891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60891#issuecomment-489223866
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easy fix: missing `libopcodes` in the `buildInputs`, which it would normally expect to be installed alongside/with `libbfd` (but we have them separate).
