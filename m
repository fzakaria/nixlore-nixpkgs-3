From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: telepresence doesn't build due to fuse dependency
Date: Tue, 27 Aug 2019 14:55:32 +0000
Message-ID: <57680.c525339456@nixpkgs.nixlore.dev>
In-Reply-To: <57680@nixpkgs.nixlore.dev>
References: <57680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57680#issuecomment-525339456
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got something like that:

```nix
  sshfs-fuse = stdenv.mkDerivation rec {
    version = "2.10";
    name = "sshfs-osxfuse-${version}";

    src = fetchzip {
      url = "https://github.com/libfuse/sshfs/releases/download/sshfs-${version}/sshfs-${version}.tar.gz";
      sha256 = "0r3l4jl7bkyglv78ql0cg13rfhcy6am4mgdp91kswk70j5sdmr2r";
    };

    nativeBuildInputs = [ pkgconfig ];
    buildInputs = [ osxfuse glib ];
  };
  torsocks = pkgs.torsocks.overrideAttrs (old: {
    patches = [
      ./.nix/fix-macros-for-accept4.patch
    ];

    postPatch = "";
  });
  telepresence = stdenv.mkDerivation rec {
    name = "telepresence";
    version = "0.101";

    src = fetchzip {
      url = "https://s3.amazonaws.com/datawire-static-files/telepresence/telepresence-${version}.tar.gz";
      sha256 = "0r1fi743ff0m3f8gcv6np9cn5gcil8rzz2sdrlq3a68xxv8rpa3k";
    };

    buildInputs = with python37Packages; [ python setuptools makeWrapper ];

    dontBuild = true;

    installPhase = ''
      mkdir -p $out
      mv bin libexec $out
      wrapProgram $out/bin/telepresence \
        --prefix PATH : ${lib.makeBinPath [
          osxfuse
          sshfs-fuse
          torsocks
          openssh
          coreutils
        ]}
    '';

    doCheck = false;
  };
```

Which almost work. It still fails on `sshfs` though.
