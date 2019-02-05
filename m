From: "matu3ba" <matu3ba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv + youtube-dl: Failed to initialize a decoder for codec 'av1'
Date: Tue, 05 Feb 2019 20:47:55 +0000
Message-ID: <54990.c460797364@nixpkgs.nixlore.dev>
In-Reply-To: <54990@nixpkgs.nixlore.dev>
References: <54990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54990#issuecomment-460797364
X-GitHub-Login: matu3ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You seem to have an old version of ffmpeg not supporting av1 and/or your mpv version is below 0.29.
Check by `ffmpeg -codec` and `mpv --version`.

Modifying your youtube-dl accordingly still works, here a quick and dirty fix for both programs in .config:
youtube-dl/conf:
`-f 'bestvideo[height<=720]+bestaudio/best[height<=720]'`
mpv/mpv.conf
`ytdl-format=bestvideo[height<=?720][fps<=?30][vcodec!=?vp9]+bestaudio/best`

As youtube will most likely recode all its higher quality videos (above HD quality) into vp9 and av1 (which you can see by youtube-dl -F in the note field,
you should change to a newer ffmpeg version in the longterm.
Note, that vp9 uses webm as extension and you can not directly see, if mpv/youtube-dl will work.

Do not use VapourSynth ppa, since it has no av1 enabled.

Please close this issue, if this resolves your question.
