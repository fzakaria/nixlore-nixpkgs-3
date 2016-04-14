From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive's context program hangs on scanning of `/nix/store` dir
Date: Thu, 14 Apr 2016 03:30:26 +0000
Message-ID: <14463.c209740609@nixpkgs.nixlore.dev>
In-Reply-To: <14463@nixpkgs.nixlore.dev>
References: <14463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14463#issuecomment-209740609
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching the *.lua script with

```
      local cnfLuaOrig="$(realpath ./texmfcnf.lua)"
      rm ./texmfcnf.lua
      sed \
        -e 's,texmf-dist,texmf,g' \
        -e 's,texmf-local,texmf,g' \
        -e "s,\$SELFAUTOLOC,$out,g" \
        -e "s,selfautodir:/,$out/share/,g" \
        -e "s,selfautodir:,$out/share/,g" \
        -e "s,selfautoparent:/,$out/share/,g" \
        -e "s,selfautoparent:,$out/share/,g" \
        "$cnfLuaOrig" > ./texmfcnf.lua
```

brought me further. However, now back to something like the original error:

```
$ context --version

mtx-context     | ConTeXt Process Management 0.60
mtx-context     |
mtx-context     | main context file: unknown, 'context.mkiv' not found
```

```
$ make pdf 
pandoc --standalone --template style_chmduquesne.tex \
--from markdown --to context \
-V papersize=letter \
-o resume.tex resume.md; \
context resume.tex

mtx-context     | warning: no format found, forcing remake (commandline driven)
resolvers       | resolving | configuration files already identified
resolvers       | resolving | loading configuration file 'selfautodir:/share/texmf/web2c/texmfcnf.lua'
resolvers       | resolving |
resolvers       | resolving | locating list of 'home:.texlive2014/texmf-config' (runtime) (tree:///home:.texlive2014/texmf-config)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'tree', argument 'tree:///home:.texlive2014/texmf-config'
resolvers       | trees | locator 'home:.texlive2014/texmf-config' not found
resolvers       | resolving | locating list of 'home:texmf' (runtime) (tree:///home:texmf)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'tree', argument 'tree:///home:texmf'
resolvers       | trees | locator 'home:texmf' not found
resolvers       | resolving | locating list of '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-config' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-config'
resolvers       | files | file locator '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-config' not found
resolvers       | resolving | locating list of '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-var' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-var'
resolvers       | files | file locator '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-var' not found
resolvers       | resolving | locating list of '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-project' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-project'
resolvers       | files | file locator '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-project' not found
resolvers       | resolving | locating list of '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-fonts' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-fonts'
resolvers       | files | file locator '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf-fonts' not found
resolvers       | resolving | locating list of '/nix/store' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store'
resolvers       | files | file locator '/nix/store' found as '/nix/store'
resolvers       | resolving | locating list of '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf'
resolvers       | files | file locator '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf' found as '/nix/store/myzyjbvwwpmsm8c17wmdgpxnpfl0k60v-texlive-combined-2015/share/texmf'
resolvers       | resolving |
resolvers       | methods | resolving, method 'generators', how 'uri', handler 'file', argument '/nix/store'
resolvers       | expansions | scanning path '/nix/store', branch '/nix/store'
```

with the strange difference that now, as the output complains `./share/texmf-var` no
longer exists:

```
$ ls -la $(dirname $(dirname `which context`))/share
total 20
dr-xr-xr-x  5 root nixbld 4096 Dec 31  1969 .
dr-xr-xr-x  4 root nixbld 4096 Dec 31  1969 ..
dr-xr-xr-x  2 root nixbld 4096 Dec 31  1969 info
dr-xr-xr-x  2 root nixbld 4096 Dec 31  1969 man
dr-xr-xr-x 12 root nixbld 4096 Dec 31  1969 texmf
```
