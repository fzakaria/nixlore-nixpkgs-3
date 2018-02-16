From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: no pulseaudio by default
Date: Fri, 16 Feb 2018 15:27:57 +0000
Message-ID: <35041.c366266619@nixpkgs.nixlore.dev>
In-Reply-To: <35041@nixpkgs.nixlore.dev>
References: <35041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35041#issuecomment-366266619
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am strongly against this change.  This PR does not even make it easier to run a system without pulseaudio running.  It just causes lots of unnecessary rebuilds if you want to use pulseaudio.

I think that we should build packages with all optional dependencies included whenever possible so that it is possible to use the binary cache.  In the case of pulseaudio, there is not even a big change in closure size.
