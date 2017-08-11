From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Fri, 11 Aug 2017 14:01:43 +0000
Message-ID: <24944.c321820876@nixpkgs.nixlore.dev>
In-Reply-To: <24944@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#issuecomment-321820876
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropbox build is affected by this change:

```
Builder called die: Cannot wrap /nix/store/g7fnci9zvasw0jqb6a33f49hx72y58hy-dropbox-32.4.23/opt/dropbox/dropbox because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/4j3i3dggkig9hy6mgf9iwraf1y932s1q-hook/nix-support/setup-hook
36 makeWrapper /nix/store/4j3i3dggkig9hy6mgf9iwraf1y932s1q-hook/nix-support/setup-hook
1001 genericBuild /nix/store/xa5a2jlryx7mwadpxg0zgn83rpf66qxy-stdenv/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
```

**UPDATE:** fixed in 516ba12b6de82559e604de53eeedd42f886df62f
