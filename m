From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Thu, 22 Sep 2016 02:10:26 +0000
Message-ID: <18803.c248793402@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-248793402
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda how is it different from having to look up most of the other functions people have put in `lib`, most of which have short and fairly succinct definitions that someone factored out because they were used in many places?

As I said, I'm mostly ambivalent about this, but it seems like a weird line to draw in the sand and declare awful. To me it's on the edge of a useful abstraction. Back when we had `goPackages`, I noticed that 99% of the go packages were the same call to `buildGoPackage` and `fetchFromGitHub` and pulling out the first 8 characters of the sha1 revision, so I gave that thing a name and saved everyone a ton of work writing the same composition of basic error-prone functionality every time. Yes, there was a tiny amount of lookup overhead, but ultimately people just pattern match when they write this stuff and I don't think `mkEnableOption` changes that.

Ultimately, I don't understand why people seem to care so much about something that feels so bikesheddy. If consensus is to remove it, I won't fight it, but it doesn't honestly seem that bad to me.
