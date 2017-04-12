From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Wed, 12 Apr 2017 18:37:56 +0000
Message-ID: <24844.c293669472@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-293669472
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `LD_LIBRARY_PATH` won't be searched if the `DT_NEEDED` entry contains a slash (`_dl_map_object` in glibc sources). So the current libGL driver selection breaks.

Hopefully we have that converted to use `libglvnd` some day. Maybe @edolstra knows other places where `LD_LIBRARY_PATH` is used and/or needed.
