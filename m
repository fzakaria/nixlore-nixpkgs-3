From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwallet-pam: just provide plugin path for qtbase
Date: Wed, 08 Apr 2020 19:51:05 +0000
Message-ID: <84689.c611159092@nixpkgs.nixlore.dev>
In-Reply-To: <84689@nixpkgs.nixlore.dev>
References: <84689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84689#issuecomment-611159092
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build fails for me:
> 
> ```
> Builder called die: makeWrapper doesn't understand the arg QT_PLUGIN_PATH
> Backtrace:
> 105 makeWrapper /nix/store/akb1l64z5f8w0k473zzwyvc5y6jlaqks-hook/nix-support/setup-hook
> 145 wrapProgram /nix/store/akb1l64z5f8w0k473zzwyvc5y6jlaqks-hook/nix-support/setup-hook
> 81 _callImplicitHook /nix/store/izwfky32fcnz4gg9vj6yl35x0x4x2g4v-stdenv-linux/setup
> 98 _eval /nix/store/izwfky32fcnz4gg9vj6yl35x0x4x2g4v-stdenv-linux/setup
> 41 runHook /nix/store/izwfky32fcnz4gg9vj6yl35x0x4x2g4v-stdenv-linux/setup
> 1189 fixupPhase /nix/store/izwfky32fcnz4gg9vj6yl35x0x4x2g4v-stdenv-linux/setup
> 1299 genericBuild /nix/store/izwfky32fcnz4gg9vj6yl35x0x4x2g4v-stdenv-linux/setup
> 2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
> ```

Updated with a fix for this - I was just passing in wrong args to wrapProgram.
