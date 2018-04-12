From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixtools.modprobe: fix
Date: Thu, 12 Apr 2018 16:18:44 +0000
Message-ID: <38860.c380862569@nixpkgs.nixlore.dev>
In-Reply-To: <38860@nixpkgs.nixlore.dev>
References: <38860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38860#issuecomment-380862569
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg

> Isn't modprobe a Linux-specific binary anyways? It shouldn't need any abstraction

Right now that's mostly true. It is still useful for shell scripts, etc. that only need "modprobe" or other tools. Also, most people don't know that "kmod" provides userspace modprobe - so having it here is an easy way for users to fix "modprobe not found" errors. Definitely will wait before these commands make sense tree wide.
