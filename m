From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update lilypond*
Date: Tue, 11 Jun 2019 13:51:55 +0000
Message-ID: <62937.c500850933@nixpkgs.nixlore.dev>
In-Reply-To: <62937@nixpkgs.nixlore.dev>
References: <62937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62937#issuecomment-500850933
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. It actually works like this:

```nix
self: super {
  my-idris = super.idrisPackages.with-packages (with super.idrisPackages; [ contrib pruviloj ]);
}
```

So maybe this would be a feasible goal:
```nix
self: super {
  lilypond-with-improviso = super.lilypond-with-fonts (with super.openlilylib-fonts; [ improviso ]);
}
```
