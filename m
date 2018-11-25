From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: enable subtitles filter
Date: Sun, 25 Nov 2018 11:03:55 +0000
Message-ID: <50996.c441432044@nixpkgs.nixlore.dev>
In-Reply-To: <50996@nixpkgs.nixlore.dev>
References: <50996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50996#issuecomment-441432044
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised that I probably got the ffmpeg packaging philosophy wrong. The `ffmpeg-full` package already supports the subtitles filter, so maybe the correct fix here would be to remove libass from the build dependencies of the minimal `ffmpeg` packages instead of enabling its use.

I just tried this and ffmpeg als builds correctly when removing libass. So this is now more of a design decision.
