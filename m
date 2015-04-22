From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidEnv.platformTools: add /bin
Date: Wed, 22 Apr 2015 15:04:02 +0000
Message-ID: <7515.c95224108@nixpkgs.nixlore.dev>
In-Reply-To: <7515@nixpkgs.nixlore.dev>
References: <7515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7515#issuecomment-95224108
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this expression in my local overrides:

```
androidDevEnv = with self; stdenv.mkDerivation {
  name = "android-dev-env-0";
  unpackPhase = ":";
  installPhase = ''
    mkdir -p $out/bin
    ln -sv ${androidenv.platformTools}/platform-tools/adb $out/bin/adb
    ln -sv ${androidenv.platformTools}/platform-tools/fastboot $out/bin/fastboot
  '';
};
```
