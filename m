From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages that depend on JVM fail to build: "missing C library: jvm"
Date: Thu, 24 Nov 2016 20:51:38 +0000
Message-ID: <20669.c262843253@nixpkgs.nixlore.dev>
In-Reply-To: <20669@nixpkgs.nixlore.dev>
References: <20669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20669#issuecomment-262843253
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this in configuration-common.nix might be useful. I'm not sure exactly how it should be packaged, though.

    jni =  overrideCabal super.jni (drv: {
      extraLibraries = [pkgs.openjdk];
      configureFlags = ["--extra-lib-dirs=${pkgs.openjdk}/lib/openjdk/jre/lib/amd64/server"];
    });
