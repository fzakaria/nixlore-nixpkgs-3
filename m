From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: modernize
Date: Mon, 21 Dec 2026 08:25:11 +0000
Message-ID: <605373.rc4998605678@nixpkgs.nixlore.dev>
In-Reply-To: <605373.patch.0e5cc37bc864@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev> <605373.patch.0e5cc37bc864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373#discussion_r4998605678
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221082511.Xgvf6fAWgXBezSMAaZW4JKpchbCNHw3sDiqlhLfk5nY@z>

> diff --git a/pkgs/by-name/sw/switchaudio-osx/package.nix b/pkgs/by-name/sw/switchaudio-osx/package.nix
> @@ -36,9 +39,10 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "Command-line utility to manage audio input/output devices on macOS";
>      homepage = "https://github.com/deweller/switchaudio-osx";
> +    changelog = "https://github.com/deweller/switchaudio-osx/releases";

There's nothing on that page. You probably want this instead:


```suggestion
    changelog = "https://github.com/deweller/switchaudio-osx/releases/tag/${finalAttrs.version}";
```

Can you please check the other changelogs as well?
