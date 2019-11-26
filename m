From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yadm: add missing dependencies
Date: Tue, 26 Nov 2019 15:48:44 +0000
Message-ID: <73615.r323085451@nixpkgs.nixlore.dev>
In-Reply-To: <73615@nixpkgs.nixlore.dev>
References: <73615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73615#pullrequestreview-323085451
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also notice that this package doesn't produce any log when built and the man page isn't compressed. This is because of the custom `buildCommand`

You could replace the whole buildCommand with:

```nix
  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dt $out/bin $src/yadm
    install -Dt $out/share/man/man1 $src/yadm.1
    install -D $src/completion/yadm.zsh_completion $out/share/zsh/site-functions/_yadm
    install -D $src/completion/yadm.bash_completion $out/share/bash-completion/completions/yadm.bash
    runHook postInstall
  '';
```

Then the normal fixup phase would automatically patch any shebang and compress man pages.
Plus the build gets logged which could be useful for checks on Hydra.
