From: "baconpaul" <baconpaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Sat, 18 Apr 2020 12:17:02 +0000
Message-ID: <82308.rc410690405@nixpkgs.nixlore.dev>
In-Reply-To: <82308.rc410663599@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.rc410663599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r410690405
X-GitHub-Login: baconpaul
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

Yeah that makes sense - there’s no reason to run them any time other than after build. 

A couple of the tests have tolerance problems I’m chasing and will fail about one time in 20 just FYI.
