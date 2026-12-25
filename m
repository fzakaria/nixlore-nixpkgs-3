From: "alorans" <alorans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.13
Date: Fri, 25 Dec 2026 01:48:36 +0000
Message-ID: <594509.rc5051688001@nixpkgs.nixlore.dev>
In-Reply-To: <594509.patch.209a236ca5c2@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev> <594509.patch.209a236ca5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#discussion_r5051688001
X-GitHub-Login: alorans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225014836.I1zxseSr2rnWgTCS2QFz1MKbCY0-7q6y-SkbvyyLc98@z>

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix

With the enableJavaFX override, this results in version openjdk 21.0.11 and Zulu21.50+19-CA. This is vulnerable to java4shell.

By removing the override and just using `jdk = zulu21`, it results in the patched version opendfk 21.0.13.1 and Zulu21.53+201+CA, which is safe.
