From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treesheets segfaults when built from source, but not when installed from cache
Date: Thu, 09 Aug 2018 09:58:58 +0000
Message-ID: <44259.c411704925@nixpkgs.nixlore.dev>
In-Reply-To: <44259@nixpkgs.nixlore.dev>
References: <44259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44259#issuecomment-411704925
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets stranger. So I downloaded the latest version of the treesheets source code from git, then put a default.nix file in the directory:
```nix
with import <nixpkgs> {};
stdenv.mkDerivation rec {
  name    = "treesheets-${version}";
  version = "2018-07-20";

  src = fetchFromGitHub {
    owner  = "aardappel";
    repo   = "treesheets";
    rev    = "52aa49ef12430ecb33535bcaabcdd2119801e734";
    sha256 = "02q3fyh6a3c8cfkp2j13qpca486nj0f080xrx4hdzczrzmhqhhmm";
  };

  buildInputs = [ wxGTK31 makeWrapper ];

  preConfigure = "cd src";

  postInstall = ''
    mkdir "$out/share" -p
    cp -av ../TS "$out/share/libexec"

    mkdir "$out/bin" -p
    makeWrapper "$out/share/libexec/treesheets" "$out/bin/treesheets"

    mkdir "$out/share/doc" -p

    for f in readme.html docs examples
    do
      mv -v "$out/share/libexec/$f" "$out/share/doc"
      ln -sv "$out/share/doc/$f" "$out/share/libexec/$f"
    done

    mkdir "$out/share/applications" -p
    mv -v "$out/share/libexec/treesheets.desktop" "$out/share/applications"
    substituteInPlace "$out/share/applications/treesheets.desktop" \
      --replace "Icon=images/treesheets.svg" "Icon=$out/share/libexec/images/treesheets.svg"
  '';

  meta = with stdenv.lib; {
    description = "Free Form Data Organizer";

    longDescription = ''
      The ultimate replacement for spreadsheets, mind mappers, outliners,
      PIMs, text editors and small databases.

      Suitable for any kind of data organization, such as Todo lists,
      calendars, project management, brainstorming, organizing ideas,
      planning, requirements gathering, presentation of information, etc.
    '';

    homepage    = http://strlen.com/treesheets/;
    maintainers = with maintainers; [ obadz ];
    platforms   = platforms.linux;
    license     = licenses.zlib;
  };
}
```
then, if I type `nix-build` and then `./result/bin/treesheets`, the program runs as expected.

But if I take the very same file and put it into the nixpkgs repository (which was up to date with master as of 1 week ago), the resulting executable segfaults.

(side note: in order to put this file into the nixpkgs repository, you need to set `wxGTK` to `wxGTK31`, which requires an edit to `all-packages.nix`)
