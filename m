From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sun, 03 May 2020 07:43:36 +0000
Message-ID: <86459.c623069749@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#issuecomment-623069749
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I started thinking if I should still implement the option (3) you mentioned: make nerdfonts an attribute set similarly as `pythonPackages`. Personally, I would prefer this solution the most, but I think it isn't possible to keep it backwards compatible so that `nerdfonts` installs all nerdfont fonts. Unless, I give a different name for the attribute set (e.g., `nerdfontsPackages`) and make `nerdfonts` such that it symlink joins all packages in `nerdfontsPackages` attribute set. Not sure whether to break backwards compatibility or introduce `nerdfontsPackages` or if there's some better solution. Personally, I'd just break backwards compatibility and make `nerdfonts` an attribute set.

Regarding automating the attribute names: I don't think that needs to be automated necessarily. If it is made so that if there's no defined mapping from the font name (e.g., `SourceCodePro`) to an attribute name (e.g., `source-code-pro`), an error will be raised when running `nix-build -A nerdfonts`, then it's easy to detect those when updating the package. The manual fix requires very little work: just write the attribute name for the new font that has been added since the previous release. This amount of manual work is very typical in nixpkgs derivations. It's not comparable to manually checking if new fonts have been added to the release page or updating sha256 of each font, which both you have brilliantly automated. So, I don't see it as a problem, if the mapping from the font name to an attribute name needs to be maintained manually because the need for the need for the tiny amount of manual work can be detected automatically (thanks to your efforts).

Why would I prefer this kind of solution?

1. Package searches will give you those nerdfonts packages when searching for a font name (e.g., `nix search iosevka`).
2. Installing a single font is easy and doesn't require overriding, which is more hidden and non-trivial solution.
3. It would automatically guide users to install only those fonts that they want instead of installing all nerdfonts by default when they are interested in only one or a few of them.
4. If someone wants to install all nerdfonts, it could still be done as `lib.attrValues nerdfonts`. So, there's a simple solution for this usecase too.
5. EDIT: Conceptually, I think each font in nerdfonts is a separate package similarly as all other fonts are separate packages too.
6. EDIT: Some code completion tools can list the fonts because they are proper attributes.

But if you feel that you wouldn't approve this kind of solution, then I won't of course waste my time on it. Just wanted share these thoughts.
