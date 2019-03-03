From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken screen locker
Date: Sun, 03 Mar 2019 10:19:14 +0000
Message-ID: <56195.c469008748@nixpkgs.nixlore.dev>
In-Reply-To: <56195@nixpkgs.nixlore.dev>
References: <56195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56195#issuecomment-469008748
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strange that the packages of root seep through to my normal user.

Yes, I was also surprised when I found out.  Couldn't find any documentation on it, either.  Supposedly the intended behavior is that root can modify the system (for everyone) in a non-declarative manner.  If you look at your `PATH` variable, you can see that this takes priorty over `/run/current-system/...` stuff.
