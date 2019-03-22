From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: TEXMFLOCAL should not point to TEXMFDIST
Date: Fri, 22 Mar 2019 13:47:22 +0000
Message-ID: <58026.c475626915@nixpkgs.nixlore.dev>
In-Reply-To: <58026@nixpkgs.nixlore.dev>
References: <58026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58026#issuecomment-475626915
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped my customization here:
https://gist.github.com/clefru/9ed1186bf0b76d27e0ad20cbd9966b87

It boils down to adding a custom package (minionpro availble for my [NUR overlay](http://github.com/clefru/nixover-clefru)) and running:
```
perl `type -P updmap.pl` --sys --enable Map=MinionPro.map --enable Map=MyriadPro.map
```
in postBuild.
