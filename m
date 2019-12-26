From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: Unable to find pkexec or kdesudo.
Date: Thu, 26 Dec 2019 20:49:29 +0000
Message-ID: <76526.c569131432@nixpkgs.nixlore.dev>
In-Reply-To: <76526@nixpkgs.nixlore.dev>
References: <76526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76526#issuecomment-569131432
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried
```
# Fix sudo-prompt pkexec path https://github.com/NixOS/nixpkgs/issues/76526
postPatch = ''
  source_file="resources/app/node_modules.asar"
  unpacked_dir="node_modules"
  output_file="node_modules.asar"

  ${nodePackages.asar}/bin/asar extract "$source_file" "$unpacked_dir"
  substituteInPlace "$unpacked_dir/sudo-prompt/index.js" \
    --replace "/usr/bin/pkexec" "pkexec"
  ${nodePackages.asar}/bin/asar pack "$unpacked_dir/" "$output_file"
  mv -f "$output_file" "$source_file"
  rm -rf "$unpacked_dir"
'';
```

but It didn't work, with surprising errors in `code --verbose` like either the unpacked node_modules or the binaries weren't patched correctly.
