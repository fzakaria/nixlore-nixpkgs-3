From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: optimising store breaks ruby?
Date: Thu, 25 Sep 2014 17:14:45 +0000
Message-ID: <4266.c56851683@nixpkgs.nixlore.dev>
In-Reply-To: <4266@nixpkgs.nixlore.dev>
References: <4266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4266#issuecomment-56851683
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I wasn't paying attention to the actual error :poop:.

So either https://github.com/NixOS/nixpkgs/blob/52d9c93abef582cfa32d94397aa86f0aa169917c/pkgs/stdenv/generic/setup.sh#L464 needs to change so it unlinks hardlinks while copying, or the build needs to be patched so it doesn't fail on that same-file error...
