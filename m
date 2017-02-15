From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: init at 20170209.17b641d
Date: Wed, 15 Feb 2017 22:01:26 +0000
Message-ID: <22777.c280154242@nixpkgs.nixlore.dev>
In-Reply-To: <22777@nixpkgs.nixlore.dev>
References: <22777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22777#issuecomment-280154242
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh If `kbfs` is mounted, but the `keybase` service is NOT running, then `keybase-gui` seems to hang. (Basically every operation on `/keybase` seems to hang if `kbfsfuse` doesn't manage to connect to the `keybase` service, at least for me). What do you think about swapping the checks in the wrapper? I.e. first checking that the service is running, and then that the filesystem is mounted.

(I only managed to have a quick peek now, will have better look later.)
