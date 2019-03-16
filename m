From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPlain.aarch64-linux failing to build on aarch64 on master and release-18.09
Date: Sat, 16 Mar 2019 01:51:47 +0000
Message-ID: <57733.c473488493@nixpkgs.nixlore.dev>
In-Reply-To: <57733@nixpkgs.nixlore.dev>
References: <57733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57733#issuecomment-473488493
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenJDK 11.0.1 did not contain libfreetype, but OpenJDK 11.0.2 does contain libfreetype:

    $ for i in *.tar.gz; do echo $i; tar tf $i | grep -i freetype; done
    OpenJDK11U-jdk_aarch64_linux_hotspot_11.0.1_13.tar.gz
    OpenJDK11U-jre_aarch64_linux_hotspot_11.0.2_7.tar.gz
    jdk-11.0.2+7-jre/lib/libfreetype.so
    jdk-11.0.2+7-jre/legal/java.desktop/freetype.md
    OpenJDK11U-jre_x64_linux_hotspot_11.0.2_9.tar.gz
    jdk-11.0.2+9-jre/legal/java.desktop/freetype.md
    jdk-11.0.2+9-jre/lib/libfreetype.so

... so of the two aforementioned changes ( https://paste.debian.net/1073300/ ), the upgrade to 11.0.2 likely triggered this: commit ef02c63ba159b1e7d65db192e4078a951d107107 .
