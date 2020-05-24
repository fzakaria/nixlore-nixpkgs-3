From: "6AA4FD" <6AA4FD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Sun, 24 May 2020 19:02:42 +0000
Message-ID: <71283.c633278482@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-633278482
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon It's really just a version bump. It also overrides the modDirVersion so I can use the fix version (y in x.x.y) nixpkgs has even if it's different from the patch which might be inadvisable. Is adding -rtX to buildLinux.version fixing the modDirVersion issue in musnix?

The rest of the differences are just pruning the deadline patch, getting rid of kernel.optimize (you should probably package that kind of thing as a kernel patch with an extraConfig attr), getting rid of latency_top. Debatably either "cleaning up" or lazily removing useful stuff.

Polyphone is irrelevant to the kernel, this is just the overlay for my whole audio configuration module. It's a program for writing .sf2 files which is useful for some sampling workflows if you want to program them with midi. Think water droplets or desk slaps.
