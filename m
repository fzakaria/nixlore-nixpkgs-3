From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6 -> 1.0.8
Date: Tue, 12 Apr 2022 14:32:16 +0000
Message-ID: <65029.c1096808167@nixpkgs.nixlore.dev>
In-Reply-To: <65029@nixpkgs.nixlore.dev>
References: <65029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65029#issuecomment-1096808167
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting https://github.com/NixOS/nixpkgs/issues/64817#issuecomment-950180666 so that info is visible here:
> There exist bzip2 archives in the wild which cannot be extracted by the 1.0.6 that's in nixpkgs due to the fix for CVE-2019-12900. It takes some gymnastics to use them in derivations, etc. because bzip2 is such a core package. It would be nice to be able to upgrade to 1.0.8, which can handle these files, or move to the 1.1 series as default.

2.1.1 is still unreleased. As far as I can tell Ubuntu, Fedora and Arch are still shipping 1.0.8.

Also according to https://blog.micahsnyder.dev/posts/2021-06-05-03-bzip2-project.html the maintainer is now
Micah Snyder and the 1.0 and 1.1 branches can both be found at https://gitlab.com/bzip2/bzip2. The GitLab repo we fetch for 2.1.1 could also be updated accordingly. That same repo also has 1.0.8.

One example for an impacted archive is that NixOS cannot unpack without deliberately getting the newer `bzip2` package is https://developer.nvidia.com/embedded/l4t/r32_release_v7.1/t210/jetson-210_linux_r32.7.1_aarch64.tbz2

EDIT: Looking at the various attempts I see now how much of a pain it seems to be to fix this by updating to 1.0.8.
