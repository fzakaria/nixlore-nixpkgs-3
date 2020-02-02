From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages: Fix closure size
Date: Sun, 02 Feb 2020 08:26:16 +0000
Message-ID: <78855.c581111170@nixpkgs.nixlore.dev>
In-Reply-To: <78855@nixpkgs.nixlore.dev>
References: <78855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78855#issuecomment-581111170
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wow, this cuts down the closure size by almost half

```
[nix-shell:~/.cache/nixpkgs-review/pr-78855-2]$ nix path-info -Sh ./results/dotnet-sdk_3
/nix/store/ipq4myhb1bxmi93c5l8r3i42qp33q14l-dotnet-sdk-3.1.101	 387.4M
[nix-shell:~/projects/nixpkgs]$ nix path-info -Sh ./result
/nix/store/f3cvcvf900h9svrn52dj2cnz63zy3f23-dotnet-sdk-3.1.101	 687.6M
```
