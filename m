From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Fri, 13 Mar 2020 20:45:58 +0000
Message-ID: <82291.rc392464972@nixpkgs.nixlore.dev>
In-Reply-To: <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev> <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#discussion_r392464972
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams/default.nix b/pkgs/applications/audio/ams/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ] ++ (with qt5; [
> +    qtbase
> +    qttools
> +  ]);
> +
> +  meta = with stdenv.lib; {
> +    description = "Realtime modular synthesizer for ALSA";
> +    homepage = http://alsamodular.sourceforge.net;

I still see this one:

```suggestion
    homepage = "http://alsamodular.sourceforge.net";
```
