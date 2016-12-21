From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssrc: init at 1.33
Date: Wed, 21 Dec 2016 12:11:52 +0000
Message-ID: <21318.rc93427151@nixpkgs.nixlore.dev>
In-Reply-To: <21318.patch.f4d1b6f78138@nixpkgs.nixlore.dev>
References: <21318@nixpkgs.nixlore.dev> <21318.patch.f4d1b6f78138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21318#discussion_r93427151
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ssrc/default.nix b/pkgs/applications/audio/ssrc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ssrc ssrc_hp $out/bin
> +    '';
> +
> +  meta = {

Please use:

```
meta = with stdenv.lib; {
```

and then drop `stdenv.lib` prefixes before the attributes below
