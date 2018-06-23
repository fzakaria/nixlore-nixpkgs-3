From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi-ffmpeg-codecs build fails
Date: Sat, 23 Jun 2018 11:33:01 +0000
Message-ID: <39590.c399669002@nixpkgs.nixlore.dev>
In-Reply-To: <39590@nixpkgs.nixlore.dev>
References: <39590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39590#issuecomment-399669002
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Providing a Vivaldi output from chromium (as @matthewbauer suggests) is difficult because chromium moves at a different speed than Vivaldi, so the resulting library may not fit properly. I don't know how often this happens, but it looks like upstream ffmpeg changes their ABI fairly often.

The build actually isn't that much of an issue. The only difficulty is having to download and extract the full chromium tarball, the compile times are short as we only need `libffmpeg.so`.

>What's the intended use of ffmpeg-vivaldi-codecs?

Vivaldi (the company) cannot distribute certain codecs in ffmpeg in their packages, so we have to compile that separately.
