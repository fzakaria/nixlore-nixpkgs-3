From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake-cli: 3.33.0 -> 3.36.0
Date: Tue, 08 Dec 2026 18:49:39 +0000
Message-ID: <598869.c7527480138@nixpkgs.nixlore.dev>
In-Reply-To: <598869@nixpkgs.nixlore.dev>
References: <598869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598869#issuecomment-7527480138
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208184939.djTzSIZ24IcSw6PvMPs97fkGp5dlnOv4vk4spZpCJAM@z>

> Thanks for this PR!
> 
> I tested this on x86, ARM and Mac M5, and it's all good!
> 
> I don't really understand the Mac, but maybe the file system "remembers" the case sensitivity, and so the comment should say "case-insensitive", rather than "case-sensitive"?

UPDATE: You're right.

Apple's file systems are case-~sensitive~insensitive by default ~("Filename" and "filename" can co-exist as different files)~ while the common Linux filesystems ~ignore~ use case ~("Filesystem" and "filesystem" refer to the same file.)~

This can cause trouble when we download a repo with mixed-case filenames (`Installation Guide.pdf`) and get different hashes on Darwin vs. Linux. If you ever see this, a `postFetch` hook gives you a chance to rename or remove those files before Nix computes the hash.
