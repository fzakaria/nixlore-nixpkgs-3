From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.1.1 -> 0.2.0
Date: Tue, 20 Mar 2018 17:25:39 +0000
Message-ID: <37352.c374685153@nixpkgs.nixlore.dev>
In-Reply-To: <37352@nixpkgs.nixlore.dev>
References: <37352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37352#issuecomment-374685153
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update!

Building this locally failed due to missing dep on libxml2, consider fixing along the lines of commit here:

https://github.com/dtzWill/nixpkgs/commits/andrewrk-zig-0.2.0

Which at least fixes the build for me.

Unfortunately staging is, well, a staging area and often doesn't have everything prebuilt.  You're right that's unrelated to zig entirely :).

-------

Tried this with  the tetris OpenGL example, and once I entered an appropriate nix-shell (`nix-shell -p epoxy -p glfw -p libpng`) it compiled and runs! :+1:
