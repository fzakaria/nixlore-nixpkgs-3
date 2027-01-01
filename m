From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-ffmpeg: remove duplicate patch
Date: Fri, 01 Jan 2027 13:37:42 +0000
Message-ID: <610048.c8282206707@nixpkgs.nixlore.dev>
In-Reply-To: <610048@nixpkgs.nixlore.dev>
References: <610048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610048#issuecomment-8282206707
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't fetchpatch this, it's reverting part of a patch that's inside the sources. When the patch is removed from ffmpeg, this will either work fine because it's already in upstream ffmpeg, or fail to build because of an undefined symbol.
