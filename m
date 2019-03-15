From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPlain.aarch64-linux failing to build on aarch64 on master and release-18.09
Date: Fri, 15 Mar 2019 23:59:06 +0000
Message-ID: <57733.c473476316@nixpkgs.nixlore.dev>
In-Reply-To: <57733@nixpkgs.nixlore.dev>
References: <57733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57733#issuecomment-473476316
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/89032524 was the first failing build on release-18.09. The changes since the last successful build are all JDK/JRE related: https://paste.debian.net/1073300/

[kodiPlain's build error](https://hydra.nixos.org/build/89032524/nixlog/1) suggests a problem with Freetype:

    build/video/video.a(Teletext.cpp.o):Teletext.cpp:function CTeletextDecoder::EndDecoder(): error: undefined reference to 'FTC_Manager_Done'
    build/video/video.a(Teletext.cpp.o):Teletext.cpp:function CTeletextDecoder::RenderCharIntern(TextRenderInfo_t*, int, TextPageAttr_t*, int, int): error: undefined reference to 'FTC_SBitCache_Lookup'

and I see that from that log file that cmake has managed to grab freetype from the JRE (unexpected!):

    -- Found FreeType: /nix/store/3vslpb5ksghr02vb58vvpv2c3hv1ig32-adoptopenjdk-jre-hotspot-bin-11.0.2/lib/libfreetype.so (found version "22.0.16") 

Compare that to [kodiPlain's last successful build log](https://hydra.nixos.org/build/88979570/log), in which cmake found freetype from freetype (as expected):

    -- Found FreeType: /nix/store/p14jcjs9ij0jfd9pgyq7gxpdl8k1kgj1-freetype-2.9/lib/libfreetype.so (found version "22.0.16")
