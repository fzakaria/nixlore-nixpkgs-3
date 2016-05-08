From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sun, 08 May 2016 20:40:16 +0000
Message-ID: <14907.c217744795@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-217744795
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly I'm not on Darwin, but an acquaintance is:

```
bash-3.2$ env $'new\nline=something' bash -c 'declare -a args=(); eval "$(env -0 | cut -z -d= -f1 | while IFS= read -r -d '\'\'' varName; do echo '\''args+=('\''\'\'\''env: '\''"${varName//\'\''/\'\''\\\'\''\'\''}"\'\'\'')'\''; done)"; for var in "${args[@]}"; do echo "$var"; done'
env: illegal option -- 0
usage: env [-i] [name=value ...] [utility [argument ...]]
cut: illegal option -- z
usage: cut -b list [-n] [file ...]
       cut -c list [file ...]
       cut -f list [-s] [-d delim] [file ...]
```

...*sigh*. We have a problem!
