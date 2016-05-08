From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sun, 08 May 2016 20:36:20 +0000
Message-ID: <14907.c217744609@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-217744609
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Using tr with octal escapes probably could be the problem here.
The escaping boils down to `s/'/'\\''/g` (escapeing `'` in bash) and I think it should work on Darwin as well.
@abbradar or somebody else on Darwin, can you please test whether the following one-liner works?

``` bash
env $'new\nline=something' bash -c 'declare -a args=(); eval "$(env -0 | cut -z -d= -f1 | while IFS= read -r -d '\'\'' varName; do echo '\''args+=('\''\'\'\''env: '\''"${varName//\'\''/\'\''\\\'\''\'\''}"\'\'\'')'\''; done)"; for var in "${args[@]}"; do echo "$var"; done'
```

The output should be the current environment variables along with this in between:

```
env: new
line
```
