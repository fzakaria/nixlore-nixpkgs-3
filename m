From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.starfish: init at 0.1.3
Date: Sun, 14 Jul 2019 18:07:54 +0000
Message-ID: <64692.c511223611@nixpkgs.nixlore.dev>
In-Reply-To: <64692@nixpkgs.nixlore.dev>
References: <64692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64692#issuecomment-511223611
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
    # specifically needed for darwin
    export HOME=$(mktemp -d)
    mkdir -p $HOME/.matplotlib
    echo "backend: ps" > $HOME/.matplotlib/matplotlibrc
```

@worldofpeace this is needed for the darwin compatibility. Should I do an `if stdenv.isdarwin then ... else ...` instead of putting it together?
