From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Tue, 07 Apr 2015 20:59:49 +0000
Message-ID: <7160.c90731008@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-90731008
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 
Only ffmpeg-full uses v4l, but I switched it from v4l-utils -> libv4l so it won't pull in QT, mariadb, etc...

@edolstra @vcunat 
Yeah, I simplified maintenance quite a bit because the default version (ffmpeg) includes backwards compatibility for all versions, but now only includes features required by anything that builds against it.  Because the features are required by something building against it they are not optional (thus removing most optionals).  The full ffmpeg (ffmpeg-full) keeps all the optionals, but no longer includes backwards compatibility which simplifies that version.

ffmpeg-full is only used if you want to use ffmpeg directly, not to build against so you only pull in the dependency bloat if you want additional ffmpeg features (some of these could be disabled).
