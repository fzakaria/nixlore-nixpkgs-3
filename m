From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sun, 08 May 2016 17:10:14 +0000
Message-ID: <14907.c217734016@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-217734016
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also dislike temporary files, but the escaping here... I can't really parse it :-)

Hmm, null character can't be used in `$IFS`, but `=` is also disallowed in variable names (on system/C level), so this should work:

``` bash
  local IFS==
  local varNames=$(env -0 | cut -z -d= -f1 | tr '\000' '=')
  for varName in $varNames; do
    args+=("--subst-var" "$varName")
  done
```

\+ the things around, e.g. filtering vars according to the first character, etc.
