From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: fix build
Date: Fri, 09 Aug 2019 12:52:12 +0000
Message-ID: <65637.rc312464528@nixpkgs.nixlore.dev>
In-Reply-To: <65637.rc309199477@nixpkgs.nixlore.dev>
References: <65637@nixpkgs.nixlore.dev> <65637.rc309199477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65637#discussion_r312464528
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18609,7 +18609,7 @@ in
>  
>    spotifyd = callPackage ../applications/audio/spotifyd {
>      withALSA = stdenv.isLinux;
> -    withPulseAudio = config.pulseaudio or true;

sorry for the late response. I think we should not enable pulseaudio on darwin, so `config.pulseaudio or stdenv.isLinux` may be an alternative; but since spotifyd is broken on darwin, and I can't manage to fix it, it does not matter right now.
