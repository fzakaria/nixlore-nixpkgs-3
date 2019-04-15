From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableGhostscriptFonts enabled, but no ghostscript fonts are showing up
Date: Mon, 15 Apr 2019 16:37:24 +0000
Message-ID: <59379.c483327075@nixpkgs.nixlore.dev>
In-Reply-To: <59379@nixpkgs.nixlore.dev>
References: <59379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59379#issuecomment-483327075
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the option:

```
fonts.fontconfig.allowType1 = true;
```

And now the ghostscript fonts are working. At a minimum the `enableGhostscriptFonts` documentation should mention this requirement. Even better would be if `enableGhostscriptFonts` enabled the option, or at least gave a warning or error if `allowType1` is not `true`.

I am leaving this issue open since `enableGhostscriptFonts = true` is not sufficient to enable the ghostscript fonts.
