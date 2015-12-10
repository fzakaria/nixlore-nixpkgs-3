From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSChrootEnv requires root, possibly unnecessarily
Date: Thu, 10 Dec 2015 12:04:57 +0000
Message-ID: <11559.c163591681@nixpkgs.nixlore.dev>
In-Reply-To: <11559@nixpkgs.nixlore.dev>
References: <11559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11559#issuecomment-163591681
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to implement `buildFHSUserEnv` in bash first before moving on to Ruby. I can't remember exact problems, but it seemed impossible to get proper user and filesystem namespace with mounts and user map using bash. It was something to do with `unshare` and `mount` and friends being separate forked processes.
