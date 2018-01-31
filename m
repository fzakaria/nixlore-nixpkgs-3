From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos tests fails depending on its name
Date: Wed, 31 Jan 2018 01:33:51 +0000
Message-ID: <34393.c361793803@nixpkgs.nixlore.dev>
In-Reply-To: <34393@nixpkgs.nixlore.dev>
References: <34393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34393#issuecomment-361793803
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I don't get error `Died at /nix/store/...` nor `Failed to connect socket ./monitor`.
Counting the characters of the output path (/nix/store/...) this is what happens:

| count | result |
|:-------:|:-------|
| 0<n≤192 | *builds* |
| 192<n≤226 | `error: getting status of '/nix/store/...'` |
| \>226 | `error: opening lock file '/nix/store/...'` |

I'm using nixUnstable (1.12pre5849_74f75c85) and NixOS (18.03pre125953.5402412b972).
