From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service request: Signal DBus Service
Date: Sun, 27 Oct 2019 00:44:04 +0000
Message-ID: <62102.c546651696@nixpkgs.nixlore.dev>
In-Reply-To: <62102@nixpkgs.nixlore.dev>
References: <62102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62102#issuecomment-546651696
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding `libmatthew_java`  to `signal-cli`'s `PATH` like so:

```
installPhase = ''
      mkdir -p $out/bin
      cp -r lib $out/lib
      cp bin/signal-cli $out/bin/signal-cli
      wrapProgram $out/bin/signal-cli \
      --prefix PATH : ${lib.makeBinPath [ pkgs.jre_headless pkgs.libmatthew_java ]} \
      --set JAVA_HOME ${pkgs.jre_headless}
    '';
```

But I get the same error when trying to run `signal-cli` as daemon. @aanderse do you have any idea of what I could be doing wrong?
