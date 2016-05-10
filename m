From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: patch paths into texmf.cnf instead of environment variables
Date: Tue, 10 May 2016 03:27:34 +0000
Message-ID: <12768.c218050187@nixpkgs.nixlore.dev>
In-Reply-To: <12768@nixpkgs.nixlore.dev>
References: <12768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12768#issuecomment-218050187
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause of the texlinks/fmutil error message. The following set of environement
variables shouldn't have been removed in the original patch:

```
   export TEXMFCNF="$out/share/texmf/web2c"
    export TEXMFDIST="$out/share/texmf"
    export TEXMFSYSCONFIG="$out/share/texmf-config"
    export TEXMFSYSVAR="$out/share/texmf-var"
```

It seems that some tex tools are required during the the combine stage (texlinks) which
uses fmutils. We cannot remove these env variables as the tools are not yet patched!
So restoring these variables (not the wrappers) seems to fix packages such as lilypond.
