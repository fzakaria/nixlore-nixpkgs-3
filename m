From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail drops OpenGL support
Date: Fri, 06 May 2022 12:58:09 +0000
Message-ID: <55191.c1119589448@nixpkgs.nixlore.dev>
In-Reply-To: <55191@nixpkgs.nixlore.dev>
References: <55191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55191#issuecomment-1119589448
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following made WebGL (on `firefox-bin`) work for me:

```nix
 programs.firejail = {
    enable = true;
    wrappedBinaries = {
      firefox        = {
        executable = "${lib.getBin pkgs.firefox-bin}/bin/firefox";
        extraArgs = [
          "--whitelist=/run/opengl-driver"
        ];
     };
  };
};

```
