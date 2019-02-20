From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Wed, 20 Feb 2019 14:44:35 +0000
Message-ID: <56037.c465605781@nixpkgs.nixlore.dev>
In-Reply-To: <56037@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#issuecomment-465605781
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled across this PR while looking for prometheus 2 support and thought I would chime in with my personal preferences as a user of NixOS for breaking upgrades like this.

I would prefer that Prometheus 2 support got its own module that can run side by side with existing Prometheus 1 setups and then that a warning was added to the old module that it is deprecated and will be removed in the future. At a later date like a year from now we then remove the old module leaving only the new module.

I prefer this because it gives me fair warning that I need to take action but also gives me several options for what action I can take. It allows me to just nuke the old data like @fpletz prefers. It allows me to keep running the old version but with only historic data for the deprecation period and the new version with recent data. Or it allows me to just copy the deprecated module and take on supporting that module myself.

The one thing I never want though is for me to just lose data on an OS upgrade with no warning.
