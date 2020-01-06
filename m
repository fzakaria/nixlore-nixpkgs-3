From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd: Failed to set DNS configuration
Date: Mon, 06 Jan 2020 13:25:33 +0000
Message-ID: <76969.c571137139@nixpkgs.nixlore.dev>
In-Reply-To: <76969@nixpkgs.nixlore.dev>
References: <76969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76969#issuecomment-571137139
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karolchmist Can you run `diff` on your system build from https://github.com/NixOS/nixpkgs/commit/dad49d0b5ec032d32f7780d9853ea1cc28a91c37 to https://github.com/NixOS/nixpkgs/commit/cdf79db19d6ce1f305acebd86dabd58edb42e7c0 and show the result? You can find all previous system builds in `/nix/var/nix/profiles/system-*` so it should be something like

```
diff /nix/var/nix/profiles/system-100 /nix/var/nix/profiles/system-101
```

This will show exactly what ended up being different for that commit
