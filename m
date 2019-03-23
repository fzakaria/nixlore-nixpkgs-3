From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-6.1.5.2 is broken (fails to open any files)
Date: Sat, 23 Mar 2019 11:13:13 +0000
Message-ID: <57957.c475861038@nixpkgs.nixlore.dev>
In-Reply-To: <57957@nixpkgs.nixlore.dev>
References: <57957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57957#issuecomment-475861038
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's exclude crazy versions
```nix
with import <nixpkgs> {};
runCommand "test-lo" {
  buildInputs = [
    libreoffice tigervnc xorg.xprop xorg.twm
  ];

} ''
  export LOCALE_ARCHIVE="${glibcLocales}/lib/locale/locale-archive"
  export LANG=en_GB.UTF-8
  export LC_MESSAGES=en_US.UTF-8
  export FONTCONFIG_FILE=${makeFontsConf {
     fontDirectories = [ dejavu_fonts ];
  }}
  
  export HOME="$out/home"
  mkdir -p "$HOME"
  cd "$out"
  
  ascii_string="qwe"
  lgc_string="bвδ"
  echo "$lgc_string" > "$lgc_string.txt"
  echo "$ascii_string" > "$ascii_string.txt"
  
  libreoffice --headless --convert-to odt "./$ascii_string.txt"
  libreoffice --headless --convert-to odt "./$lgc_string.txt"
  
  ls
''
```
This creates two `.odt` files just fine for me (I have pushed and improved wrapper that doesn't complain as much inside build sandbox, but even with the old wrapper it should work).

Does this work for you?
