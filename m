From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-bash-completions: lazy load aware install
Date: Sun, 10 Dec 2017 12:32:11 +0000
Message-ID: <32539.c350545123@nixpkgs.nixlore.dev>
In-Reply-To: <32539@nixpkgs.nixlore.dev>
References: <32539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32539#issuecomment-350545123
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that we should maintain the list of available completions in two places (the shell script and the nix file). We may use
```bash
commands=(
    $(
        complete() { shift 2; echo "$@"; }
        source _nix
    )
)
```
or
```bash
commands=(
    $(
        source _nix
        complete -p | awk '$3 == "_nix_completion" { print $4 }'
    )
)
```
