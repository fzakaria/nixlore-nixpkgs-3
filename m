From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: Path Fix
Date: Wed, 24 Mar 2021 03:34:55 +0000
Message-ID: <83261.c805461329@nixpkgs.nixlore.dev>
In-Reply-To: <83261@nixpkgs.nixlore.dev>
References: <83261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83261#issuecomment-805461329
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, sure:

```nix
{ fetchFromGitHub
, curl
, ffmpeg
, lib
, lsb-release
, makeWrapper
, motion
, python3Packages
, v4l_utils
, which
}:
let
  pypkgs = python3Packages;

  bins = [ ffmpeg lsb-release motion (v4l_utils.override { withGUI = false; }) which ];

in
pypkgs.buildPythonApplication rec {
  pname = "motioneye";
  version = "0.42.1";

  src = fetchFromGitHub {
    owner = "ccrisan";
    repo = pname;
    # python3
    rev = "25ee8195a699b70c7c6986f702d369201ad71656";
    sha256 = "sha256-1bG8Bb5u/nv7aQzsG6Bg12YUg+0GwTcBnrhWk0E7Kw4=";
  };

  buildInputs = bins;

  postPatch = ''
    substituteInPlace motioneye/scripts/relayevent.sh \
      --replace curl ${curl}/bin/curl
  '';

  postInstall = ''
    mv $out/${pypkgs.python.sitePackages}/motioneye/scripts/*.sh $out/bin
    rmdir $out/${pypkgs.python.sitePackages}/motioneye/scripts
  '';

  # I don't know why I can't just use buildInputs
  makeWrapperArgs = [
    "--prefix PATH : ${lib.makeBinPath bins}"
  ];

  propagatedBuildInputs = with pypkgs; [ jinja2 pillow pycurl pytz six tornado_5 ];

  doCheck = false;

  meta = with lib; {
    description = "MotionEye";
    maintainers = with maintainers; [ peterhoeg ];
  };
}
```
