From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: also patch `texmfcnf.lua`
Date: Tue, 10 May 2016 03:35:03 +0000
Message-ID: <14681.c218050985@nixpkgs.nixlore.dev>
In-Reply-To: <14681@nixpkgs.nixlore.dev>
References: <14681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14681#issuecomment-218050985
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I succeed in building lilypond by restoring the following set of env vars:

```
    export TEXMFCNF="$out/share/texmf/web2c"
    export TEXMFDIST="$out/share/texmf"
    export TEXMFSYSCONFIG="$out/share/texmf-config"
    export TEXMFSYSVAR="$out/share/texmf-var"
```

which are required during the combing step as some tex tools are used as part of this
step which are not yet patched (as this is part of the step)!

Should include this as part of the #15340 pull request.
