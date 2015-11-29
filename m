From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add phoebus
Date: Sun, 29 Nov 2015 13:36:11 +0000
Message-ID: <11301.c160416938@nixpkgs.nixlore.dev>
In-Reply-To: <11301@nixpkgs.nixlore.dev>
References: <11301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-160416938
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adam Russell notifications@github.com writes:

> Pardon my still relative newness and not knowing your lingo yet. By adding a "generic input" of `extraThemes`, do you mean to replace the `theme ? "default"` input _parameter_? Do you mean for it to refer to a zip of the theme? What should it default to?

Yes! My suggestion is that the theme parameter shouldn't be a string
naming a theme, but a directory containing the theme itself.

The difference is, that this allows the user to add new themes without
modifying the dwarfFortress expression at all. Your solution hardcodes
the available theme in default.nix itself.

An implementation cold look similar to this:

```
{ ..., theme ? null }:

stdenv.mkDerivation {
  ...                  

  postInstall = lib.optionalString (theme != null) ''
    cp -vr ${theme} $out/ # Or however you copy theme files into DF
  '';

  ...
}

```

You would use it like this:

```
dwarf_fortress_phoebus = dwarf_fortress.override {
  theme = import games/dwarf_fortress/themes/phoebux.nix { };
}
```

> And what do you mean by a nix expression copying the file specified by `extraThemes`? What would it do with it then? What should be overridden? How would the user not write any nix at the same time as writing a Nix package override?
> 
> That's a lot of questions, I realize. Maybe you can point me to some examples?
> 
> Sorry I'm just having trouble seeing how to solve this generically when it's entirely likely each theme will be packaged differently.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/11301#issuecomment-160371822
