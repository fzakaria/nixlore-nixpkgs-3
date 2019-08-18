From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex MPV Shim
Date: Sun, 18 Aug 2019 15:51:20 +0000
Message-ID: <66808.c522333026@nixpkgs.nixlore.dev>
In-Reply-To: <66808@nixpkgs.nixlore.dev>
References: <66808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66808#issuecomment-522333026
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted the following derivation:
```
{ config, pkgs, ... }:
let
  plex-mpv-rev = "6ecc912a4f41586719c3430870db4004022a30a7";
  plex-mpv-shim = pkgs.python3Packages.buildPythonApplication rec {
    pname = "plex-mpv-shim";
    version = "0.1-${plex-mpv-rev}";
    name = "${pname}-${version}";
    src = pkgs.fetchFromGitHub {
      owner = "iwalton3";
      repo = "plex-mpv-shim";
      rev = plex-mpv-rev;
      sha256 = "1kh4p91sf7yxdrkrwfhd2wj5xzkssixxpb3y89c9ybf6wdr00lpz";
    };
    propagatedBuildInputs = with pkgs.python3Packages; [ mpv requests ];
  };
in {
  environment.systemPackages = [ plex-mpv-shim ];
}
```

Unfortunately it fails with the following error: 
```
Processing ./Plex_MPV_Shim-0.2-py3-none-any.whl
Requirement already satisfied: requests in /nix/store/qssdbbm50hxjsd59ivbx5ml0iahb49wd-python3.7-requests-2.21.0/lib/python3.7/site-packages (from Plex-MPV-Shim==0.2) (2.21.0)
Collecting python-mpv (from Plex-MPV-Shim==0.2)
  Could not find a version that satisfies the requirement python-mpv (from Plex-MPV-Shim==0.2) (from versions: )
No matching distribution found for python-mpv (from Plex-MPV-Shim==0.2)
builder for '/nix/store/6mf4skgqq8zvgdl2k4affssj5sx6xigc-plex-mpv-shim-0.1-6ecc912a4f41586719c3430870db4004022a30a7.drv' failed with exit code 1
```

Assistance requested.
