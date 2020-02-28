From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Fri, 28 Feb 2020 02:35:09 +0000
Message-ID: <79975.c592281538@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-592281538
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eraserhd I gave this a try and was successful:

```bash
for in in {1..5}; do nix-build -A parinfer-rust.cargoDeps --check || exit 1; done 
```
If you are able to reproduce the issue you saw, please do let me know, as mentioned above.  In the meantime, I'm sweeping forward the remaining PRs that can be done without https://github.com/NixOS/nixpkgs/pull/80262
