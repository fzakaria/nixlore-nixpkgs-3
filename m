From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update lilypond*
Date: Tue, 11 Jun 2019 13:33:42 +0000
Message-ID: <62937.c500843102@nixpkgs.nixlore.dev>
In-Reply-To: <62937@nixpkgs.nixlore.dev>
References: <62937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62937#issuecomment-500843102
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:tada: Thanks, @7c6f434c! Let me know if you have any on how to improve the `with-fonts` expression. I'd love to be able to replace usage like this:

```nix
self: super {
  lilypond-with-improviso = super.lilypond-with-fonts.override {
    fonts = with super.openlilylib-fonts; [ improviso ];
  };
}
```

with this:
```nix
self: super {
  lilypond-with-improviso = super.lilypond-with-fonts [ improviso ];
}
```

...but I don't know how to support it. It seems like `haskellPackages` and `idrisPackages` do something similar.
