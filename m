From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: build the lazy_extractors module to improve startup time
Date: Wed, 08 May 2019 01:50:10 +0000
Message-ID: <61115.rc281888573@nixpkgs.nixlore.dev>
In-Reply-To: <61115.patch.840f4888c095@nixpkgs.nixlore.dev>
References: <61115@nixpkgs.nixlore.dev> <61115.patch.840f4888c095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61115#discussion_r281888573
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
> @@ -42,6 +42,10 @@ buildPythonPackage rec {
>          ++ lib.optional phantomjsSupport phantomjs2;
>      in [ ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"'' ];
>  
> +  preBuild = ''

Can't we do
```
setupPyBuildFlags = [
  "build_lazy_extractors"
];
```
