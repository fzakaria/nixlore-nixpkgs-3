From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/stlink update
Date: Mon, 13 Feb 2017 21:07:33 +0000
Message-ID: <22581.c279522536@nixpkgs.nixlore.dev>
In-Reply-To: <22581@nixpkgs.nixlore.dev>
References: <22581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22581#issuecomment-279522536
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rongcuid: Hm, I never heard of that convention. Seems odd. Do you have a link? I removed the "fix/" prefix, squashed and pushed to master (9775a26da39e72298bae1914ddec24799f80e33f). Thanks!

Btw, I noticed a couple of things (for possible future work):
1. the pkgconfig file is installed with wrong includedir path. Not sure if it's upstream or us that are messing it up, but it ends up with a version suffix, but in the file system the include dir is version-less. Since this is a new feature (previous versions didn't ship pkgconfig file), I didn't think it was important enough to fix right now.
2. If cmake finds GTK, it'll build some sort of stlink GUI tool. Perhaps we want to add enable building that (optionally).
