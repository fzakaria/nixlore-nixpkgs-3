From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Wed, 11 Mar 2020 00:03:54 +0000
Message-ID: <82291.rc390679045@nixpkgs.nixlore.dev>
In-Reply-To: <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev> <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#discussion_r390679045
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams/default.nix b/pkgs/applications/audio/ams/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  patches = [ ./Make-vocoder-module-compatible-to-C-11.patch ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Realtime modular synthesizer for ALSA";
> +    homepage = http://alsamodular.sourceforge.net;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ stdenv.lib.maintainers.sjfloat ];

see my other comment, you'll need to be in the maintainers list, and then this will work fine :)
```suggestion
    maintainers = with maintainers; [ sjfloat ];
```
