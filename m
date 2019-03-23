From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for passExtensions packages?
Date: Sat, 23 Mar 2019 15:09:24 +0000
Message-ID: <56850.c475877392@nixpkgs.nixlore.dev>
In-Reply-To: <56850@nixpkgs.nixlore.dev>
References: <56850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56850#issuecomment-475877392
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to look into this a bit. With this in  `environment.systemPackages`:

```
(pass.withExtensions (ext: [  # Base pass secret mgr + extensions
        ext.pass-genphrase # generate memorable passphrases
        ext.pass-import    # import from other password managers
        ext.pass-update    # helpful password change workflow
      ]))
```

Then `man pass-genphrase` gives `No manual entry for pass-genphrase`. However, if I do:

```
nix run nixpkgs.passExtensions.pass-genphrase
```

Then `man pass-genphrase` does show the corresponding manual page.

I then tried adding `passExtensions.pass-genphrase` to my `environment.systemPackages` directly in addition to configuring it as an extension and after switching to the new configuration `man pass-genphrase` also worked.

If my quick attempt to follow the logic in the main `pass` derivation is correct, it uses `buildEnv` to produce a store path that contains all of the files installed by all selected extensions, this is depended on as a `buildInput` so it is available in the main pass derivation, and then that derivation manually links the extensions directory of the `buildEnv` store path into the extensions directory location in the man pass derivation output. 

It makes sense to me that the manual pages and other files of a `buildInput` of a derivation that is in the system environment packages would not themselves be made available in the system environment, so I think the right thing to do here might be for the main pass derivation to also link the man pages of extensions into its own output manual directory, but I have run out of time to try that today.
