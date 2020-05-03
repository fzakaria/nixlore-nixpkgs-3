From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cmake paths patch 1/? (boost, aws-sdk-cpp)
Date: Sun, 03 May 2020 23:38:00 +0000
Message-ID: <85254.c623202618@nixpkgs.nixlore.dev>
In-Reply-To: <85254@nixpkgs.nixlore.dev>
References: <85254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85254#issuecomment-623202618
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this!  I had stumbled on the broken aws-sdk-cpp pcfiles a while ago, but hacked it up with a local overlay fix using `sed` since I didn't have the time to stitch together the proper, clean fix.

I've built and verified this fixes the issue; can you send a backport PR to 20.03 as well?

Separately, it'd be nice if we had some kind of automated pkg-config file validation check, like making sure includedirs and libdirs actually exist, which would fail the build if not.
