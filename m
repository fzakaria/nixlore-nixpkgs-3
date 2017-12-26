From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval
Date: Tue, 26 Dec 2017 17:19:39 +0000
Message-ID: <33077.c353991626@nixpkgs.nixlore.dev>
In-Reply-To: <33077@nixpkgs.nixlore.dev>
References: <33077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33077#issuecomment-353991626
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checks fail because of https://github.com/grahamc/ofborg/issues/25, but doing a review locally with:

```
$ cp ~/projects/ofborg/ofborg/src/outpaths.nix .; nix-env --file ./outpaths.nix --query --available --json  --arg checkMeta true --show-trace > /dev/null ; echo $?
0
```

indicates this fixes the eval issue.
