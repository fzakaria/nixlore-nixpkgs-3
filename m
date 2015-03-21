From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Sat, 21 Mar 2015 19:21:41 +0000
Message-ID: <3594.c84429891@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-84429891
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nodePackages problematic commits (master):

Memory usage: 5149MB (105% increase)
Time to evaluate: 244s (16% increase)

Without the problematic commits (51d465646a8e74a5fcff48f1fb11310119c6ef1f):

Memory usage: 2508MB
Time to evalute: 209s

PS: tested with 

```
`which time` -f "%P %M" /nix/store/kdfywafkcyhnws66i06va6vn83xihzmi-hydra-0.1pre1234-abcdef/bin/hydra-eval-jobs /home/ielectric/dev/nixpkgs/nixos/release-combined.nix >/dev/null
```
