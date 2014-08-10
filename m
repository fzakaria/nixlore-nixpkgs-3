From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling freetype inside fonts makes everything go into infinite loop somewhere.
Date: Sun, 10 Aug 2014 09:43:55 +0000
Message-ID: <3515.c51710449@nixpkgs.nixlore.dev>
In-Reply-To: <3515@nixpkgs.nixlore.dev>
References: <3515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3515#issuecomment-51710449
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, doing this will result in adding `<dir>` element into `fonts.conf` that refers to a nonexistent directory. And fontconfig is unfortunately very sensitive to valid config. I suspect that is the cause. We could check against supplying such parameters in build-time.
