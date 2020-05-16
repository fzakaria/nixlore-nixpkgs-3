From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: setup addOpenGLRunpath
Date: Sat, 16 May 2020 19:23:12 +0000
Message-ID: <87588.c629694477@nixpkgs.nixlore.dev>
In-Reply-To: <87588@nixpkgs.nixlore.dev>
References: <87588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87588#issuecomment-629694477
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the `addOpenGLRunpath $out/lib/lib….so*` to `addOpenGLRunpath $out/lib/lib….so`, as there's only one "real" `.so.X.Y.Z` library, and the rest is less specific symlinks pointing to that file.
