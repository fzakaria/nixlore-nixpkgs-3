From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustpbx: init at 0.5.2-rc
Date: Mon, 14 Dec 2026 10:00:35 +0000
Message-ID: <599123.r6328210637@nixpkgs.nixlore.dev>
In-Reply-To: <599123@nixpkgs.nixlore.dev>
References: <599123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599123#pullrequestreview-6328210637
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214100035.tb6nVAToRxVbs8zvLNZYeFDzeYTCQRvqmROO6VRGD1E@z>

We also need to update the Cargo.lock file after upgrading to the more recent 0.5.2 release.

```console
nix shell nixpkgs#cargo --command \
  cargo generate-lockfile \
  --manifest-path "path/to/Cargo.toml"
```
