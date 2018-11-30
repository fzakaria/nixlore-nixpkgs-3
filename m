From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_legacy340: remove
Date: Fri, 30 Nov 2018 08:11:59 +0000
Message-ID: <51220.c443124994@nixpkgs.nixlore.dev>
In-Reply-To: <51220@nixpkgs.nixlore.dev>
References: <51220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51220#issuecomment-443124994
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

304 was discontinued end of 2017 and won't get updates for newer kernel / X.org versions by nvidia anymore. In theory, it should still work with 4.14, though. @volth can you confirm that? Not sure whether that failed as well in Mic's build failure list.
We could then whitelist it for 4.14 and drop it when NixOS drops 4.14, it will definitely never gain support for newer kernels, and will probably break with a future X.org version as well.

340 will still be updated by nvidia until the end of 2019 to support new kernels and X.org versions. With the recent update & backport, it *should* work across all kernels again, I have it running here based on 4.19. I'll try to provide the nvidia updates until then.

Source: https://nvidia.custhelp.com/app/answers/detail/a_id/3142
