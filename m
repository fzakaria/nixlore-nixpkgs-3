From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ffmpeg dependency to 0.10 in oraclejdk7
Date: Wed, 04 Jun 2014 17:18:49 +0000
Message-ID: <2101.c45121844@nixpkgs.nixlore.dev>
In-Reply-To: <2101@nixpkgs.nixlore.dev>
References: <2101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2101#issuecomment-45121844
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat it seems like the dependency isn't needed at all (grepping through ldd doesn't show any reference). The problem with the java packaging is that testing that `java` works is not enough, because java dynamically loads some libraries, but it does so only if they're used, so just running `java` doesn't test everything. I used javaFX and java examples the last time I changed the dependencies I think, maybe that could be added as a test for java? 

EDIT: Removing the ffmpeg dependency shows that `libavcodec.so.52` is not found (ldd). It could however be that java detects this and doesn't load the library in that case. That is even probably the case, because the offending file is `jre/lib/amd64/fxavcodecplugin-52.so`, and there also exists `jre/lib/amd64/fxavcodecplugin-53.so` so I guess that java just loads the one that is available.
