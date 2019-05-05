From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix home-assistant netatmo support
Date: Sun, 05 May 2019 14:01:30 +0000
Message-ID: <60947.c489429299@nixpkgs.nixlore.dev>
In-Reply-To: <60947@nixpkgs.nixlore.dev>
References: <60947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60947#issuecomment-489429299
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at long term maintenance, wouldn't it be better to keep the default checkPhase? If we do and upstream adds tests, it will either transparently work or require us to take further action at that time (disable or fix). Whereas if we doCheck = false it seems like there's potential for it slipping through a version bump unnoticed.

I also don't see C++ autotools packages disabling the default checkPhase when "make check" does nothing, which is akin to this situation.

\</nitpicking> (but really I'm just trying to understand better if there's an established convention, and why)
