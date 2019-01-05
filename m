From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ovito is broken [no Qt]
Date: Sat, 05 Jan 2019 16:41:52 +0000
Message-ID: <53421.c451670172@nixpkgs.nixlore.dev>
In-Reply-To: <53421@nixpkgs.nixlore.dev>
References: <53421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53421#issuecomment-451670172
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging it! @costrouc. However I made a bit of a mistake in my bug report. The bug is when the package is run in a pure environment. Namely, the error is when you do:

```bash
nix-shell -p ovito --pure
```

The fix is also correspondingly trivial, I will add a pull request to get the exact dependencies listed.
