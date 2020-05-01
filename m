From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Fri, 01 May 2020 15:11:05 +0000
Message-ID: <83479.c622426984@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-622426984
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse  I rebased and fixed the test.

The problem was that I referenced the `etesync-dav` user and group to copy the keys in `ExecStartPre` and on the very first run, the user & group weren't created yet (I guess due to `DynamicUser=true`). I'm not sure why it was working before, but it might have been due to running with `-A driver` and accidentally reusing existing VM state.

Anyways, I realized I don't need to do this step as root (via `ExecStartPre=+...`) or use `install`. Since the script runs as the correct user anyways `cp` looks like it works just fine.
