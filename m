From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv + youtube-dl: Failed to initialize a decoder for codec 'av1'
Date: Fri, 16 Aug 2019 21:29:11 +0000
Message-ID: <54990.c522157367@nixpkgs.nixlore.dev>
In-Reply-To: <54990@nixpkgs.nixlore.dev>
References: <54990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54990#issuecomment-522157367
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As _ghost_ already (kind of) mentioned `libaom` is currently broken.
Bumping `ffmpeg-full` to 4.2 and adding `libdav1d/dav1d` as an additional dependency at least solves the decoding problem (haven't tried to encode anything with `libaom` yet).

I guess it would be sensible to update that package as well in #66527 .

Depending on how broken `libaom` actually is it would be also sensible to comment the relevant section in `ffmpeg-full` as at least mpv tries to use `libaom` first (-> mpv has to be run with `--vd=libdav1d`)
