From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmit: add missing mesa dependency
Date: Mon, 31 Aug 2015 01:13:18 +0000
Message-ID: <9560.c136227356@nixpkgs.nixlore.dev>
In-Reply-To: <9560@nixpkgs.nixlore.dev>
References: <9560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9560#issuecomment-136227356
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the 15.09 release, `qt53` will still exist, that should be a suitable replacement for `qt5Full`. The latter was just `qt53` + documentation + an IDE; I don't know why it was in the `buildInputs` to begin with.

For the audio problem, IIRC, Qt 5.4 uses a newer version of GStreamer, so perhaps this program needs to be wrapped with the correct paths. Or, whoever tried to update it before didn't have the correct version installed.
