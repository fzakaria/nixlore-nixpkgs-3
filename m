From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Tue, 17 Sep 2019 12:56:57 +0000
Message-ID: <44426.c532208394@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-532208394
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this PR of mine solves this issue: https://github.com/NixOS/nixpkgs/pull/67422

It allows overrides of the form
```nix
python3.pkgs.overrideScope' (self: super: {
  # ...
})
```

Without discarding previous changes.

And this with very little code changed.
