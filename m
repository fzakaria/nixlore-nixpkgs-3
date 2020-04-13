From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezloader-remix: init at 4.3.0
Date: Mon, 13 Apr 2020 18:48:04 +0000
Message-ID: <85091.c613037780@nixpkgs.nixlore.dev>
In-Reply-To: <85091@nixpkgs.nixlore.dev>
References: <85091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85091#issuecomment-613037780
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I had a brief discussion about this PR on IRC in #nixos-chat with a few
others.

One of the major points of contention was the fact that you're shipping an
AppImage from a Dropbox, which may or may not be the project's official host.
There are too many extra steps to attempt to verify the AppImage hasn't been
tampered with (join the Telegram, download, compare hashes against the published
md5s (!!), make sure you trust RemixDevs, etc).

If RemixDevs were to put up tagged releases (as seen in various GitHub
projects), I would have less of a problem with this. This way, there is only one
entity to trust: RemixDevs, as opposed to trusting RemixDevs *in addition to* the
nameless uploader to Dropbox. I don't like the idea of downloading from a
generic file host like Dropbox (and Google Drive, MEGA, etc), because there's no
way to prove it was actually RemixDevs that uploaded it.

However, a better solution would be to figure out how to build and run this from
source. No need to deal with file hosts or (as many) trust issues if you build
from the same source as everybody else.

It was suggested that a better location for this package might be the
[NUR](https://github.com/nix-community/NUR).

(One of my original reasons (as you'll see in the IRC logs) for disliking this
was its apparent use for piracy. However, seeing as we already have Sonarr and
friends in Nixpkgs, this ship has sailed and I've retracted that as a reason of
contention.)

---

IRC conversation starts here: https://logs.nix.samueldr.com/nixos-chat/2020-04-12#3309101
