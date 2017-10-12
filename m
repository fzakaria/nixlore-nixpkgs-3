From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyloggingpp: 9.95.0 -> 9.96.0
Date: Thu, 12 Oct 2017 18:53:39 +0000
Message-ID: <30337.c336232192@nixpkgs.nixlore.dev>
In-Reply-To: <30337@nixpkgs.nixlore.dev>
References: <30337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30337#issuecomment-336232192
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installation question has come up with this project [before](https://github.com/muflihun/easyloggingpp/issues/484). One slightly sticky question is where the `.cc` file should be installed. With `nix` I worry about this much less since each package has its own corner of the store, but for general usage, I guess that installing into `include` would be the most welcome option, so I have moved the `.cc` file to `$out/include`.

I'll have to figure out the easiest way for upstream's build process to generate the `.pc` file so the version information gets updated.
