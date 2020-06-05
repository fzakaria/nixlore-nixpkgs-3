From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat clashes with travis
Date: Fri, 05 Jun 2020 12:49:02 +0000
Message-ID: <40674.c639460163@nixpkgs.nixlore.dev>
In-Reply-To: <40674@nixpkgs.nixlore.dev>
References: <40674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40674#issuecomment-639460163
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be solved:
```
$ tree $(nix-build -A lolcat)
/nix/store/rjgb3c4qxvg462n9c0hyfj4prqvxmg1v-lolcat-100.0.0
├── bin
│   └── lolcat -> /nix/store/9k6dhwcwfw5h890vd64kh27dsp0lhmjs-lolcat-100.0.0/bin/lolcat
└── share
    └── man
        └── man6
            └── lolcat.6

4 directories, 2 files
```
