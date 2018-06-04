From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc-crossref is broken
Date: Mon, 04 Jun 2018 16:08:14 +0000
Message-ID: <41129.c394410565@nixpkgs.nixlore.dev>
In-Reply-To: <41129@nixpkgs.nixlore.dev>
References: <41129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41129#issuecomment-394410565
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. pandoc-crossref-0.3.2.0 requires pandoc-2.2.*, whereas nixpkgs-unstable (and master) provides pandoc-2.1.2. My workaround is to downgrade pandoc-crossref to 0.3.0.2:
```
haskell.lib.overrideCabal haskellPackages.pandoc-crossref (_: {
  version = "0.3.0.2";
  sha256 = "1igxa3pmb66gw5jgpdpx5gb7b4pi1w1r1ny0jpbfz4drbnblh320";
});
```
