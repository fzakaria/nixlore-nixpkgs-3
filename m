From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 22 Jul 2018 19:58:37 +0000
Message-ID: <43795.c406892414@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406892414
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2: In can confirm that in my CI build (which is derived from your code), I have `justStaticExecutables` set and once you do that then the build passes `--check` (since it doesn't generate any library code or interface files):

```bash
$ nix-store --realise --check /nix/store/vr213i033l681p4is3c2l3729kacwfsf-dhall-1.16.1.drv
...
warning: rewriting hashes in '/nix/store/vhdpfa4dmi4n9j8pqfz61n1lrr7wcv62-dhall-1.16.1'; cross fingers
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/vhdpfa4dmi4n9j8pqfz61n1lrr7wcv62-dhall-1.16.1
```

```bash
$ nix-store --realise --check /nix/store/s33rwklhbilijccdzgq9i5gbr60y0j1w-dhall-json-1.2.2.drv
...
warning: rewriting hashes in '/nix/store/h79vgw9d9dn4m3jicbnhs96gm90hhsdd-dhall-json-1.2.2'; cross fingers
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/h79vgw9d9dn4m3jicbnhs96gm90hhsdd-dhall-json-1.2.2
```

Relevant code here in case anybody wants to reproduce on their end:

* https://github.com/dhall-lang/dhall-haskell/blob/8b61990d6e627725f74a7805d01968143cfe28ab/default.nix
* https://github.com/dhall-lang/dhall-json/blob/fa277f47f62faed36385ad8b5a27688d9f830e32/default.nix
