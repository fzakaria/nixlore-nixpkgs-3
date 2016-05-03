From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Just strip everything by default
Date: Tue, 03 May 2016 09:54:43 +0000
Message-ID: <15087.c216483696@nixpkgs.nixlore.dev>
In-Reply-To: <15087@nixpkgs.nixlore.dev>
References: <15087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15087#issuecomment-216483696
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More info: 
The setup script has (/nix/store/2fcjgppcvy54l1j7mk4iirg46az9q7iw-stdenv-linux-boot/setup, line 774):

``` bash
    if [ -n "$setupHook" ]; then 
        mkdir -p ${!outputDev}/nix-support"
        substituteAll "$setupHook" "${!outputDev}/nix-support/setup-hook"
    fi
```

which fails because 
1. paxctl had a setupHook, and
2. somehow, ${!outputDev} is empty.

Looking further...
