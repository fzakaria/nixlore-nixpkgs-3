From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Wed, 23 Jun 2021 12:44:27 +0000
Message-ID: <81815.c866803381@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-866803381
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  okay, the cache files are a biit more complicated than I thought:

.1te files seem to be C/C++ source code, with a function `void Info(void)` that prints the title & about stuff from `list` (i.e. `ZX|1BIT|AntEater` etc). Maybe we could write a bash script that scans and collects the engines' filename, title and about texts to build the `list` file.

`hash` looks to be all the file names, truncated / left-aligned and padded to 8 characters & appended, with a \0-terminator.

  Launching & changing engines with in-store version
![grafik](https://user-images.githubusercontent.com/23431373/123105178-df534c00-d437-11eb-9a55-d4ac15ed7e61.png)
![grafik](https://user-images.githubusercontent.com/23431373/123105749-5852a380-d438-11eb-8f75-bf243da146dd.png)
![grafik](https://user-images.githubusercontent.com/23431373/123105776-5dafee00-d438-11eb-959f-3ac90be12e4c.png)
```nix
  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,lib/1tracker}

    mv colors/ docs/ engines/ examples/ fonts/ 1tracker $out/lib/1tracker/
    ln -s $out/{lib/1tracker,bin}/1tracker

    # Write list and hash files for the tracker
    pushd $out/lib/1tracker/engines
    for engine in *; do
      echo $engine
      # Ignore non-engines for list, but not for hash
      if [[ "$engine" == *.1te ]]; then
        echo $engine >> list
        grep 'SetTitle' $engine | cut -d'"' -f2 >> list
        grep 'SetAbout' $engine | cut -d'"' -f2 | sed -e 's/\\n/\n/g' >> list
        echo "###" >> list
      fi  
      printf '%-8s' ''${engine:0:8} >> hash
    done
    printf '\0' >> hash
    ln -s ./{anteater,test}.1te
    popd

    runHook postInstall
  ''; 
```
I think we can fix the cfg path problem by patching in [`SDL_GetPrefPath`](https://wiki.libsdl.org/SDL_GetPrefPath).
