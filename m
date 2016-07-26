From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix etc priority
Date: Tue, 26 Jul 2016 08:30:53 +0000
Message-ID: <16730.c235197318@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730#issuecomment-235197318
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As #17042 was merged, this PR is ready to be merged.
Since the previous merge, lot of cleanup happened so it should be easier to review. 

The core functionality of the module is not changed, just a few improvements were made:
- put all fontconfig configuration file under etc so configuration files are parsed in the right order (see PR description for detail)
- cache file, previous `00-nixos.conf`, is now also generated for the default fontconfig (`support` version).
- `generic-alias.conf` priority was changed from 60 to 30 so default fonts should always be at the head of the preferred font list.
- cleanup and comments

The installer problem should be fixed as `symlinkJoin` was changed to `buildEnv`, but `tests.installer.simple` keeps failing with what seems unrelated reasons on my machine (even when using a vanilla 16.03).

The PR was tested it with multiple font setups on a VM and a real machine.
