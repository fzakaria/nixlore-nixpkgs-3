From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: install missing libraries for nvprof
Date: Sun, 29 Mar 2020 18:29:17 +0000
Message-ID: <83291.r383440613@nixpkgs.nixlore.dev>
In-Reply-To: <83291@nixpkgs.nixlore.dev>
References: <83291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83291#pullrequestreview-383440613
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

According to https://www.pgroup.com/userforum/viewtopic.php?t=6578, simply making libcupti.so somehow available to the dynamic linker should be enough to get things working.

As `$out/bin/nvprof` already adds `$out/lib` to `LD_LIBRARY_PATH`, this is what's needed to get nvprof to discover libcupti.

Can you update the `cp` to `mv`, and update the commit message to be `cudatoolkit: install missing libraries for nvprof`
