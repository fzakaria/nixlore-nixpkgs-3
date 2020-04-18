From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Sat, 18 Apr 2020 07:42:13 +0000
Message-ID: <82308.rc410663599@nixpkgs.nixlore.dev>
In-Reply-To: <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r410663599
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out/lib/lv2
> +    cp -r target/lv2/Release/Surge.lv2/ $out/lib/lv2
> +    mkdir -p $out/lib/vst
> +    cp target/vst3/Release/Surge.so $out/lib/vst
> +    mkdir -p $out/share/surge
> +    cp -r resources/data/* $out/share/surge/
> +  '';
> +

```suggestion

  doInstallCheck = true;

  installCheckPhase = ''
    ./build-linux.sh build -p headless
    ./target/headless/Release/Surge/Surge-Headless
  '';
```

I made the tests work :) They're install checks because `surge-headless` looks for the resources in the install directory.
