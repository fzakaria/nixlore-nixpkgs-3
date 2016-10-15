From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable python support on darwin
Date: Sat, 15 Oct 2016 22:29:27 +0000
Message-ID: <19474.c254014984@nixpkgs.nixlore.dev>
In-Reply-To: <19474@nixpkgs.nixlore.dev>
References: <19474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19474#issuecomment-254014984
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be a better way to solve this issue than to disable python altogether.
veprbl provides two patches this thread: https://github.com/NixOS/nixpkgs/issues/18729 which could also solve the gdal on darwin problem. <strike>It compiles fine with these, but on my machine I still get runtime errors of a missing libgeotiff.dylib, because the rpath for it does not get embedded in the binary for some reason. I don't know yet how to solve this, but I suppose that this might be a better option.</strike>

Edit:
veprbl solved the remaining issues and we should merge his patches instead of this pull-request!
Once this pull-request gets merged: https://github.com/NixOS/nixpkgs/pull/19585 we can do the rest of the patches on top.
