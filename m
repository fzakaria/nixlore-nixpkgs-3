From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: add derivation flags to enable some official patches
Date: Wed, 18 Jul 2018 02:13:12 +0000
Message-ID: <43579.c405786315@nixpkgs.nixlore.dev>
In-Reply-To: <43579@nixpkgs.nixlore.dev>
References: <43579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43579#issuecomment-405786315
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why add an overlay when you can just add an option? Personally, I like this.

Well currently I would say discovering the patches directly through suckless.org is much easier than discovering the package arguments. We definitely can't list all of the patches at http://st.suckless.org/patches/ but we can show users how to apply any on their own. You can do something like this fairly easily:

```
let
  patch-dir = ./my-st-patch-dir;
in self: super: {
  st = super.st.override (old: {
    patches = (old.patches or []) ++ [
      (builtins.fetchurl http://st.suckless.org/patches/right_click_to_plumb/right_click_to_plumb.diff)
      ./my-custom-mod.patch
    ] ++ (map (file: patch-dir + ./. + file) (builtins.attrNames (builtins.readDir patch-dir)));
  });
}
```

If we ever get something like the module system for package flags having these here this might be worth it. But right now I would much prefer better documentation to obscure flags.
