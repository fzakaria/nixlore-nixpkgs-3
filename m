From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vinegar: split with fhs wrapped version
Date: Fri, 18 Dec 2026 22:01:21 +0000
Message-ID: <604321.c7854542318@nixpkgs.nixlore.dev>
In-Reply-To: <604321@nixpkgs.nixlore.dev>
References: <604321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604321#issuecomment-7854542318
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218220121.qvqQ6DSatXZkaOz5exqISrJYEXksOB6y5m4dnYwSCJY@z>

> I don't understand why we need this, can you explain it to me?

Currently, we are pinning vinegar to use a specific version of kombucha, but when running the command `vinegar manage` the user is supposed to be able to change and decide their own version of kombucha to use, which might depend on their system, if the kombucha build is changed from there, it breaks vinegar due to kombucha now being managed by vinegar in a non Fhs compliant environment.

Kombucha is also updating fairly quickly and has a lot of testing builds that might get deprecated/old really quickly (There were 4 updates in the last 2 days that then got deleted because they were testing updates, though they were still available to the other builds, as in builds where kombucha is managed by vinegar.

These two are things that we currently are not able to achieve in terms of keeping upstream behavior of the software. Also, reproducibility and offline availability of vinegar in general is a meh because it fetches pre-compiled binaries already (Roblox Studio builds)
