From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg has two different implementations
Date: Wed, 28 Jul 2021 18:13:12 +0000
Message-ID: <15930.c888517160@nixpkgs.nixlore.dev>
In-Reply-To: <15930@nixpkgs.nixlore.dev>
References: <15930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15930#issuecomment-888517160
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into some issue when trying `srt://` protocol. Note that `mpv` and `obs-studio` depends on `ffmpeg` to handle protocols, but they use `ffmpeg`, which is the minimum build by default, instead of `ffmpeg-full`. If I need some extra features like `srt://` in `mpv` or `obs-studio`, I need to override their dependencies all to `ffmpeg-full`, which cause these downstream packages all need to be rebuilt.

> Hmm, there is a pretty significant closure size:

@jonringer The small closure size results in lack of features for all downstream packages when used as a library.
I don't think we should prefer a *minimal* `ffmpeg` for applications. Default `ffmpeg` should have default features enabled.
