From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Wed, 25 Mar 2020 23:51:07 +0000
Message-ID: <82308.rc398239274@nixpkgs.nixlore.dev>
In-Reply-To: <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r398239274
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cp target/vst3/Release/Surge.so $out/lib/vst
> +    mkdir -p $out/share/surge
> +    cp -r resources/data/* $out/share/surge/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Synthesizer plug-in (previously released as Vember Audio Surge)";
> +    homepage = https://surge-synthesizer.github.io;

```suggestion
    homepage = "https://surge-synthesizer.github.io";
```
