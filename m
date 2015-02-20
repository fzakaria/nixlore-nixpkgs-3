From: "javier-lopez" <javier-lopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Single sh script nix package doesn't export the binary
Date: Fri, 20 Feb 2015 10:01:06 +0000
Message-ID: <6471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6471
X-GitHub-Login: javier-lopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I'm new to nix, I installed it on Ubuntu Vivid (15.04) and created a basic nix recipe which goes fine but who doesn't export the desired script at the end.
``` nix
with import <nixpkgs> {};
#{stdenv, fetchurl}:

stdenv.mkDerivation {
  name = "trash-0.1";

  src = fetchurl {
    url = https://rawgit.com/chilicuil/learn/master/sh/tools/trash;
    sha256 = "0fe78144273d6afac1cef15de4a768ceb7f689a490b3c89110179df61401afae";
  };

  #unpackPhase patchPhase configurePhase buildPhase checkPhase installPhase
  #fixupPhase distPhase
  phases = [ "unpackPhase" "installPhase" "fixupPhase" "distPhase" ];

  unpackCmd = ''
    stripHash $curSrc
    mkdir trash
    cp -prd --no-preserve=timestamps $curSrc trash/$strippedName
  '';

  installPhase = ''
    mkdir -p $out/usr/bin
    chmod +x ../trash/$strippedName
    cp -r ../trash/* $out/usr/bin
  '';

  #dontStrip = true;
  #dontPatchELF = true;
  #dontPatchShebangs = true;

  meta = {
    description = "Rm wrapper around the trash freedesktop specification.";
    homepage = https://github.com/chilicuil/learn/;
    license = "WTFPL";
    maintainers = "Javier López <m@javier.io>";
  };
}
```
**Testcase**
``` sh
$ bash <(curl https://nixos.org/nix/install)
$ source ~/.nix-profile/etc/profile.d/nix.sh
$ wget http://sprunge.us/bOdO -O trash.nix
$ nix-env -i -f trash.nix
...
patching script interpreter paths in /nix/store/q6fn9pnhz2xyfx7m5v614dz15354635b-trash-0.1
/nix/store/q6fn9pnhz2xyfx7m5v614dz15354635b-trash-0.1/usr/bin/trash: interpreter directive
changed from "/bin/sh" to "/nix/store/cxrc12hkmvrjlq747cm08av6jl41nzi1-bash-4.3-p30/bin/sh "
building path(s) '/nix/store/b45q4pjgljjv7wiv8mgwvq1bssppd9a5-user-environment'
created 7 symlinks in user environment
$ trash
The program 'trash' is currently not installed. You can install it by typing:
sudo apt-get install trash-cli
$ ls -lah /nix/store/q6fn9pnhz2xyfx7m5v614dz15354635b-trash-0.1/usr/bin/trash
-r-xr-xr-x 1 admin admin 12K Jan  1  1970 /nix/store/q6fn9pnhz2xyfx7m5v614dz15354635b-trash-0.1/usr/bin/trash
$ nix-env -q
nix-1.8
trash-0.1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6471
