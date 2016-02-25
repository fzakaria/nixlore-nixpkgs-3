From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Thu, 25 Feb 2016 18:23:49 +0000
Message-ID: <13447.c188918262@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-188918262
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I wonder how is it possible that the swraid tests do succeed most of the time: http://hydra.nixos.org/job/nixos/release-15.09/nixos.tests.installer.swraid.x86_64-linux

Note btw that the initrd kills all processes except those whose argv[0] starts with `@`, just before handing over to stage-2. The `@` also prevents systemd from killing it on shutdown. Does `mdmon` follow that convention?
