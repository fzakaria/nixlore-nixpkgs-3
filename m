From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Sun, 29 Mar 2020 10:00:43 +0000
Message-ID: <82308.rc399774160@nixpkgs.nixlore.dev>
In-Reply-To: <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r399774160
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mkdir -p $out/lib/vst
> +    cp target/vst3/Release/Surge.so $out/lib/vst
> +    mkdir -p $out/share/surge
> +    cp -r resources/data/* $out/share/surge/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "LV2 Synthesizer plug-in (previously released as Vember Audio Surge)";

Nitpick: Looking at the install phase, this seems to be a LV2 and VST plugin. Maybe include VST in the description so that people looking for VST can find it?
