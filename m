From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New package: nltk data?
Date: Tue, 12 Jan 2021 00:21:08 +0000
Message-ID: <56094.c758308787@nixpkgs.nixlore.dev>
In-Reply-To: <56094@nixpkgs.nixlore.dev>
References: <56094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56094#issuecomment-758308787
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ stdenv, lib, fetchFromGitHub, bash, python2, unzip }:
stdenv.mkDerivation rec {
  pname = "nltk_data";
  version = "3a486db7729373e7982eda3f7e6e6572c532d06c";
  src = fetchFromGitHub {
    owner = "nltk";
    repo = pname;
    rev = version;
    sha256 = "1ag0d2gxi74dsg01fnkc8fr1d5s5drvnqy389hv7zigwcxlmxdn5";
  };

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    export NLTK_DATA_DIR=$out/share/nltk_data
    export PATH=${lib.makeBinPath [ python2 unzip ]}:$PATH
    bash tools/download.sh all
  '';
}
```
I quickly put this together. It puts all of nltk_data into a single derivation, should it be split up? nltk_data is not versioned, I wonder how such packages need to be versioned. I'm also not sure whether or not this use of export is the proper way to pass environment variables and runtime dependencies to the install script. Despite its name `download.sh` doesn't download anything, so this should be perfectly pure.
