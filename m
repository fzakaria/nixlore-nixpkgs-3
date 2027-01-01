From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-nixos: 3.0.2 -> 3.2.4
Date: Fri, 01 Jan 2027 21:34:16 +0000
Message-ID: <602602.c8291463242@nixpkgs.nixlore.dev>
In-Reply-To: <602602@nixpkgs.nixlore.dev>
References: <602602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602602#issuecomment-8291463242
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One quick heads-up for when #563493 lands and you rebase this onto `master` (picking up the dropped `mcp_1` override): `v3.2.2+` added localhost HTTP tests in `tests/test_http.py`, which hit `PermissionError` in the macOS sandbox unless `__darwinAllowLocalNetworking = true;` is set on the derivation (same fix as utensils/mcp-nixos#248). Adding that line should keep `aarch64-darwin` green too!
