From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive's context program hangs on scanning of `/nix/store` dir
Date: Thu, 14 Apr 2016 04:32:36 +0000
Message-ID: <14463.c209757653@nixpkgs.nixlore.dev>
In-Reply-To: <14463@nixpkgs.nixlore.dev>
References: <14463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14463#issuecomment-209757653
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restoring the following removed build environment variables bring back the missing
`texmf-var` directory:

```
    export TEXMFCNF="$out/share/texmf/web2c"
    export TEXMFDIST="$out/share/texmf"
    export TEXMFSYSCONFIG="$out/share/texmf-config"
    export TEXMFSYSVAR="$out/share/texmf-var"
```

But now, I'm back with this hanging at 

`resolvers       | expansions | scanning path '/nix/store', branch '/nix/store'^CMakefile:5: recipe for target 'resume.pdf' failed
make: *** [resume.pdf] Interrupt`

most likely resulting from:

`resolvers       | files | file locator '/nix/store/i2k1jyb5iq8515i737hdq9wfb922asgg-texlive-combined-2015/share/texmf-config' not found`

Here are the steps of my failed attempt at fixing the problem:

https://github.com/jraygauthier/nixpkgs/compare/jrg/master_user_20160122...jraygauthier:jrg/attempt_at_fixing_context_by_patching_luascript_as_well

There should be a way to stop this parent dir search at some point so that
this process does not attempt to search the content of `/nix/store`.
