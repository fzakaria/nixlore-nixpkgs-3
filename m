From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: 1.43.0 -> 1.44.6, fixes CVE-2019-1010238
Date: Tue, 22 Oct 2019 15:40:56 +0000
Message-ID: <71571.c545024600@nixpkgs.nixlore.dev>
In-Reply-To: <71571@nixpkgs.nixlore.dev>
References: <71571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71571#issuecomment-545024600
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, the backport of the CVE patch seems to work well and requires less fiddling than the reverts. I will open a PR just for this particular aspect. What do you think of making an additional PR bringing back a newer pango version, moving fixed-up 1.43.0 to a versioned attribute, attaching it to pygtk only for now and seeing if we can keep most of the software on the most recent pango until the pygtk saga resolves itself?
