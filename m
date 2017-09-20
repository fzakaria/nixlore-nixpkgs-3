From: "DilumAluthge" <DilumAluthge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impressive broken
Date: Wed, 20 Sep 2017 07:38:07 +0000
Message-ID: <23980.c330770736@nixpkgs.nixlore.dev>
In-Reply-To: <23980@nixpkgs.nixlore.dev>
References: <23980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23980#issuecomment-330770736
X-GitHub-Login: DilumAluthge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try the following steps - they worked for me on a fresh VirtualBox.

Step 1: Add the following lines (taken from [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/my-env/default.nix)) to `~/.config/nixpkgs/config.nix`:
```
{
  packageOverrides = pkgs : with pkgs; {
    sdlEnv = pkgs.myEnvFun {
        name = "sdl";
        buildInputs = [ stdenv SDL SDL_image SDL_ttf SDL_gfx cmake SDL_net  pkgconfig];
    };
  };
}
```

Step 2: Install the environment:
```nix-env -i env-sdl```

Step 3: Load the environment:
```load-env-sdl```

Step 4: Download a sample PDF:
```nix-shell -p wget --run "wget http://web.mit.edu/rsi/www/pdfs/beamer-tutorial.pdf"```

Step 5: Open the PDF in Impressive:
```nix-shell -p pdftk -p impressive --run "impressive beamer-tutorial.pdf"```
