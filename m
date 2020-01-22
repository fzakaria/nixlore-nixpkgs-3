From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Webkitgtk fails to build on master
Date: Wed, 22 Jan 2020 16:14:59 +0000
Message-ID: <78212.c577262985@nixpkgs.nixlore.dev>
In-Reply-To: <78212@nixpkgs.nixlore.dev>
References: <78212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78212#issuecomment-577262985
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yeah, this looks like one of these weird failures where the build looks like it has finished successfully, and fetching the derivation from the cache works, but reverse dependencies fail.

I've seen those a quite a few times. Not entirely sure what's the cause. Maybe a transient failure that's been restarted manually? (I don't think reverse dependencies are restarted automatically on hydra). That would make sense as I tried to do a nix-review of gjs yesterday, and that started a webkitgtk build, but today I can fetch it successfully from the cache :confused:
