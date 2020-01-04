From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix cross compilation
Date: Sat, 04 Jan 2020 07:13:20 +0000
Message-ID: <76915.c570763332@nixpkgs.nixlore.dev>
In-Reply-To: <76915@nixpkgs.nixlore.dev>
References: <76915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76915#issuecomment-570763332
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92

I've replaced the patch step for ./configure with something a little nicer--just setting `--pkg-config=pkg-config`.

It appears at least that debian and ubuntu use these prefixed pkg-configs. Notice `aarch64-unknown-linux-gnu-pkg-config` in https://packages.debian.org/sid/arm64/pkg-config/filelist

It's unclear to me what the "right" way to do this is. Is ffmpeg in the wrong here, and if so is there some document we could point to that says so? Maybe ffmpeg could do a conditional check for the prefixed version, and then fall back to just `pkg-config`? In the absense of some more official standard, maybe they just assume distros would set the `--pkg-config` flag themselves.
