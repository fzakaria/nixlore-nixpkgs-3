From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak finding gstreamer plugins in $NIX_PROFILES
Date: Sun, 06 Nov 2016 14:46:02 +0000
Message-ID: <20207.c258685479@nixpkgs.nixlore.dev>
In-Reply-To: <20207@nixpkgs.nixlore.dev>
References: <20207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20207#issuecomment-258685479
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put the binaries in `$dev` because their intended audience seems to be developers working on GStreamer-based applications. If they are useful to end-users, then we should move them into `$bin`.

As for finding plugins in `$NIX_PROFILES`: do we want the binaries to find plugins there when the library will not? That might make debugging other applications more difficult for users.
