From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Sun, 29 Mar 2020 10:06:28 +0000
Message-ID: <82308.rc399774776@nixpkgs.nixlore.dev>
In-Reply-To: <82308.rc399774160@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.rc399774160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r399774776
X-GitHub-Login: magnetophon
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

Hmm, right. 
That reminds me, I haven't gotten the vst to work yet, but then again, I don't have any vst3 hosts installed, that I know of.
