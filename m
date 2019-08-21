From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv + youtube-dl: Failed to initialize a decoder for codec 'av1'
Date: Wed, 21 Aug 2019 16:19:02 +0000
Message-ID: <54990.c523533067@nixpkgs.nixlore.dev>
In-Reply-To: <54990@nixpkgs.nixlore.dev>
References: <54990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54990#issuecomment-523533067
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess it would be sensible to update that package as well in #66527 .
>
> Depending on how broken libaom actually is it would be also sensible to comment the relevant section in ffmpeg-full as at least mpv tries to use libaom first (-> mpv has to be run with --vd=libdav1d)

Totally forgot about this comment :o
I've just created a PR for `ffmpeg-full` as well since no one else did it yet: https://github.com/NixOS/nixpkgs/pull/67205
I've included a patch to prefer libdav1d over libaom for decoding as I also had problems with libaom.
