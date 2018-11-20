From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 21:13:21 +0000
Message-ID: <50851.c440431406@nixpkgs.nixlore.dev>
In-Reply-To: <50851@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#issuecomment-440431406
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have coreutils-8.30 in nixpkgs and it builds.

```shell
AC_TR=`acLookFor tr` 
if [ "$AC_TR" ]; then 
    # try posix-style tr 
    ABC=`echo abc | tr abcdefghijklmnopqrstuvwxyz ABCDEFGHIJKLMNOPQRSTUVWXYZ` 
    if [ "$ABC" = "ABC" ]; then 
        AC_UPPERCASE="$AC_TR abcdefghijklmnopqrstuvwxyz ABCDEFGHIJKLMNOPQRSTUVWXYZ" 
        AC_UPPER_PAT="ABCDEFGHIJKLMNOPQRSTUVWXYZ" 
    else 
        ABC=`echo abc | tr a-z A-Z` 
        if [ "$ABC" = "ABC" ]; then 
            AC_UPPERCASE="$AC_TR a-z A-Z" 
            AC_UPPER_PAT="A-Z" 
        else 
            ABC=`echo abc | tr '[a-z]' '[A-Z]'` 
            if [ "$ABC" = "ABC" ]; then 
                AC_UPPERCASE="$AC_TR '[a-z]' '[A-Z]'" 
                AC_UPPER_PAT="'[A-Z]'" 
            else 
                AC_FAIL "$AC_TR cannot translate lowercase to uppercase" 
                return 0 
            fi 
        fi 
    fi 
else 
    AC_FAIL "configure requires a functional version of tr" 
fi 
```

Here is a script. Looks like it can not find working `tr` in an environment. Do I need to add `coreutils` as explicit dependency? Is standard environment in NixOS differs?
