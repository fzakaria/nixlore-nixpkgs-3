From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 19 Nov 2015 23:29:59 +0000
Message-ID: <11156.c158233335@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158233335
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-docker-merge` creates the Dockerfile, the delta and outputs the saved image, yes. If the VM has x86 nix, yes you can do that. Note that `runInLinuxVM` bind mounts the host /nix, also I don't know if it works on darwin.

So if you have an x86 VM, and you create two docker images from there, you can merge the result of course regardless of the architecture. Basically that `nix-docker-merge` has nothing to do with nix, it only uses `nix-hash` :)
