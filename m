From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 3.43.2 -> 3.43.12 and wrap the downloaded binary
Date: Sun, 27 Nov 2016 10:25:11 +0000
Message-ID: <18532.c263114208@nixpkgs.nixlore.dev>
In-Reply-To: <18532@nixpkgs.nixlore.dev>
References: <18532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18532#issuecomment-263114208
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aflatter, we are still pre-downloading both the main binary (the loader) as well as the secondary binary, but due to ```patchelf``` shortcomings with certain go binaries, we need the fhsuserenv in order for the secondary binary to actually work.

Currently the heroku binary is broken unless you manually make a symlink in /lib64 - the userfhsenv simply works around that.

I have used this patch myself when I needed to do some work with a project hosted on heroku about a month ago, so it definitely works.
