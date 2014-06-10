From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: link againest libudev for linux, fix #2731
Date: Tue, 10 Jun 2014 11:07:01 +0000
Message-ID: <2784.c45600202@nixpkgs.nixlore.dev>
In-Reply-To: <2784@nixpkgs.nixlore.dev>
References: <2784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2784#issuecomment-45600202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to say... I made openra load libGL from `/run/opengl-driver{,-32}`, which is the correct way IMO. On non-nixos (linux) one would have to symlink their libGL in that path (using our mesa's libGL with a different driver running on the machine IMHO isn't a good idea anyway).
