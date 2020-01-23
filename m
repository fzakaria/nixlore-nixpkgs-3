From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy-mpris: init at 3.0.1 mopidy-somafm: init at 2.0.0 mopidy-youtube: 2.0.2 -> 3.0 mopidy-gmusic: 3.0.0 -> 4.0.0
Date: Thu, 23 Jan 2020 23:47:01 +0000
Message-ID: <78361.c577930913@nixpkgs.nixlore.dev>
In-Reply-To: <78361@nixpkgs.nixlore.dev>
References: <78361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78361#issuecomment-577930913
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really happy to see this, have been waiting for somebody to do that! Thank you for taking the time to update this.

This works for Mopidy-Youtube:
```
{ stdenv, python3Packages, mopidy }:

python3Packages.buildPythonApplication rec {
  pname = "mopidy-youtube";
  version = "3.0a1";
  
  src = python3Packages.fetchPypi {
    inherit version;
    pname = "Mopidy-YouTube";
    sha256 = "111b70x4z9ym5578jz3c327cj4l1vkfczgr4y3ggvapa5x2r7maf";
  };
  
  patchPhase = "sed s/bs4/beautifulsoup4/ -i setup.cfg";
  
  propagatedBuildInputs = [
    mopidy
    python3Packages.beautifulsoup4
    python3Packages.youtube-dl
    python3Packages.cachetools
  ];
  
  doCheck = false;
  
  meta = with stdenv.lib; {
    description = "Mopidy extension for playing music from YouTube";
    license = licenses.asl20;
    maintainers = [ maintainers.spwhitt ];
  };
}
```
So my uneducated guess is that there is a problem with the way beautifulsoup is packaged. Alternatively, we can submit an issue upstream asking whether `bs4` is really the correct dependency name.
