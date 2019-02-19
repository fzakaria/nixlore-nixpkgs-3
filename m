From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Tue, 19 Feb 2019 16:32:53 +0000
Message-ID: <55973.c465207381@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#issuecomment-465207381
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg only evaluates things and it's not able to evaluate the buildFHSUserEnv without building due to `readDir`. The easiest fix might be calculate `mounts`, `ro_mounts` and `blacklist` in `bwrap_cmd` instead.
