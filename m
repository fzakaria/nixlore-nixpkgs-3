From: "alorans" <alorans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.13
Date: Fri, 25 Dec 2026 01:51:26 +0000
Message-ID: <594509.rc5051701901@nixpkgs.nixlore.dev>
In-Reply-To: <594509.patch.209a236ca5c2@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev> <594509.patch.209a236ca5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#discussion_r5051701901
X-GitHub-Login: alorans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225015126.57UF7sPAt5UFaMVVdW7bUTT2aBCfcnjeXaq7Wyg7EVw@z>

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix

```suggestion
    writeShellScript "bisq-launcher" ''
      rm -f "$HOME/.local/share/Bisq/btc_mainnet/tor/version"
```
Adding this would protect against an old version of Tor being used instead of extracting the new one.
