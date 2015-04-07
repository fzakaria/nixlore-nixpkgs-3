From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Tue, 07 Apr 2015 07:53:40 +0000
Message-ID: <7160.c90435177@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-90435177
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only two packages used ffmpeg 0.5, both were broken so I removed it.  I fixed `fuppes` and got the latest version working (still need to fix the service), but ffmpeg support is explicitly disabled in their configure script since it is broken at the moment so it isn't needed and `ultrastardx` I don't think has ever built successfully (but should work with 0.10 after reviewing their source).

Since @spwhitt fixed rtmpdump & wavpack on darwin I re-enabled them.

@vcunat 
I also went ahead and switched the default version to 2.6.  The library versions haven't changed, the last major revision to any libraries was in the 2.2 -> 2.3 update (which broke vlc) so everything should build against it just fine, there shouldn't be any api breakage.

Added a final fix for ffmpeg-full to use libv4l instead of v4l-utils which will reduce dependency bloat significantly.
