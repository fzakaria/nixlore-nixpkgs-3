From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] srt-vtt: init at 2019-01-03
Date: Tue, 22 Oct 2019 02:17:00 +0000
Message-ID: <70885.rc337310859@nixpkgs.nixlore.dev>
In-Reply-To: <70885.patch.a0ab2b3072e9@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev> <70885.patch.a0ab2b3072e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885#discussion_r337310859
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Convert SRT files to VTT";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ericdallo ];
> +    homepage = https://github.com/nwoltman/srt-to-vtt-cl;
> +  };

With meta.platforms filled in, pre-build binaries will be made available.
It looks like your installPhase only works for linux, despite the developer supporting linux, osx and windows.

```suggestion
    platforms = platforms.linux;
  };
```
