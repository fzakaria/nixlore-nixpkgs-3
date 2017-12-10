From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: setuid wrappers don't work
Date: Sun, 10 Dec 2017 11:06:32 +0000
Message-ID: <32536.c350540530@nixpkgs.nixlore.dev>
In-Reply-To: <32536@nixpkgs.nixlore.dev>
References: <32536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32536#issuecomment-350540530
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that newer kernels changed the behavior of setuid in user namespaces: https://lwn.net/Articles/532593/
It is now possible to apply `setuid` flags on files in usernamespaces.
We also set capabilities for `ping` not `setuid` since two releases.
The way we use username spaces does only affect uids and mounts but never networking like it does in containers.
