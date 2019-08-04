From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wt3: 3.3.11 -> 3.4.0, wt4: 4.0.5 -> 4.1.0
Date: Sun, 04 Aug 2019 22:34:44 +0000
Message-ID: <65944.c518041640@nixpkgs.nixlore.dev>
In-Reply-To: <65944@nixpkgs.nixlore.dev>
References: <65944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65944#issuecomment-518041640
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless there's somewhere a pending, unreleased fix, I'd exclude aarch64 for now, right?

Do you mean excluding it from the supported platforms? If so, I think we shouldn't do that because it's a transitive build error:
```
builder for '/nix/store/bdbdr1nrifsx4pgnx72ydgrf8dyai8v6-firebird-2.5.7.27050-0.drv' failed with exit code 2
cannot build derivation '/nix/store/98ryhrfm8zz08bqs7jxmwim0c395fi9p-wt-3.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4i58dmnkj3jl8hl4iqqisp5pps090d34-wt-4.1.0.drv': 1 dependencies couldn't be built
```
