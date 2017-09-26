From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Selecting python interpreter in PyCharm is slow
Date: Tue, 26 Sep 2017 16:20:28 +0000
Message-ID: <29803.c332253761@nixpkgs.nixlore.dev>
In-Reply-To: <29803@nixpkgs.nixlore.dev>
References: <29803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29803#issuecomment-332253761
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, if `which python` refers to a store path (e.g. because you're in a Nix shell with Python), then yes, it takes very long. This is, however, a PyCharm issue. In any case, don't refer to store paths directly. Instead, create an `out-link` like I wrote in my previous post. That link you can put anywhere you want on your filesystem, and it won't be garbage-collected.
