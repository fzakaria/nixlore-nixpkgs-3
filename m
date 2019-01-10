From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 22:49:21 +0000
Message-ID: <53769.c453286236@nixpkgs.nixlore.dev>
In-Reply-To: <53769@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#issuecomment-453286236
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks! I got stuck for now and can't spend more time on this for a few days:

```
  installPhase = ''
    mkdir -p $out/bin
    mkdir $out/libexec
    mkdir -p $out/share/java
    cp $(find . -maxdepth 1 -perm -111 -type f) $out/bin
    cp ./*.sh $out/libexec
    cp ./*.jar $out/share/java
    for file in $out/bin/*; do
      substituteInPlace $file --replace "\$BF_DIR" $out/libexec
      substituteInPlace $file --replace "\$BF_JAR_DIR" $out/share/java
    done
  '';
```

```
$ bfconvert 
Required JAR libraries not found. Please download:
  bioformats_package.jar
from:
  https://downloads.openmicroscopy.org/latest/bio-formats/artifacts/
and place in the same directory as the command line tools.
```

Edit: jk figured it out!
