From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Sat, 13 Jul 2019 20:56:49 +0000
Message-ID: <64607.c511153090@nixpkgs.nixlore.dev>
In-Reply-To: <64607@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#issuecomment-511153090
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold up though - I forgot to actually test `ufraw` properly by opening a photo before. I downloaded a couple to check and it seems the release version is broken!

I dug around a bit more and found that someone is maintaining a fork on GitHub: https://github.com/sergiomb2/ufraw

It includes several distro patches, including the `exiv2` fix: https://github.com/sergiomb2/ufraw/commit/a13c0f7385ff873bd7cf8fc8aae8657c75fb20c8
I'm going to go ahead and update to HEAD there, since at least I can actually open one test photo with it, although not the other.
