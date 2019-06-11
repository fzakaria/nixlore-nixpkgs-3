From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update lilypond*
Date: Tue, 11 Jun 2019 13:58:18 +0000
Message-ID: <62937.c500853765@nixpkgs.nixlore.dev>
In-Reply-To: <62937@nixpkgs.nixlore.dev>
References: <62937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62937#issuecomment-500853765
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>So maybe this would be a feasible goal:
>```nix
>self: super {
>  lilypond-with-improviso = super.lilypond-with-fonts (with super.openlilylib-fonts; [ improviso ]);
>}
>```

This is basically what 
```nix
lilypond-with-fonts = fonts: callPackage … { inherit fonts; };
```
does, I think?
