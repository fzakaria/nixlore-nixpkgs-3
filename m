From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: 2.2.3 -> 2.2.4
Date: Tue, 06 Aug 2019 10:17:06 +0000
Message-ID: <64013.c518608037@nixpkgs.nixlore.dev>
In-Reply-To: <64013@nixpkgs.nixlore.dev>
References: <64013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64013#issuecomment-518608037
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully tested running the checker binary:

```
nix-env -f . -iA aspellDicts.en
nix-build -A enchant
result/bin/enchant-2 -d en_US -l README.md
nix-env -f . -e aspell-dict-en
```
