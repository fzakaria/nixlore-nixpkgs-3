From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 10
Date: Thu, 24 Nov 2016 15:02:21 +0000
Message-ID: <20647.c262795415@nixpkgs.nixlore.dev>
In-Reply-To: <20647@nixpkgs.nixlore.dev>
References: <20647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20647#issuecomment-262795415
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I did the gstreamer update to 1.10.1 due to the security issues in 7a6185d9a1eb18fa09892fdef01a5193968cf704 but didn't backport it yet because I wasn't sure if it breaks anything. I did some testing but didn't have the time to build every dependency.

The [changelog](https://gstreamer.freedesktop.org/releases/1.10/) doesn't mention any breaking or incompatible changes, though, just additions to the API. The note about packaging is not relevant for us because we don't have architecture-independent expressions. So this might actually be quite safe. :+1:
