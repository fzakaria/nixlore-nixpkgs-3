From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Biber and BibLatex incompatibility
Date: Fri, 16 Jun 2023 06:24:05 +0000
Message-ID: <88067.c1594170737@nixpkgs.nixlore.dev>
In-Reply-To: <88067@nixpkgs.nixlore.dev>
References: <88067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88067#issuecomment-1594170737
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed... Is it then possible to create some `tectonic-standalone` package without the `biber` dependency, so that we can install the appropriate versions of `biber` and `tectonic-standalone` separately, without the need to recompile the package? thinking Thanks!

You have a point. I was the one who introduced the wrapping of `tectonic` with `biber` in https://github.com/NixOS/nixpkgs/pull/128071 ... I tend to think now that it shouldn't be that way, especially with this frequent issue of incompatibility. I pushed that as well to #237900 .
