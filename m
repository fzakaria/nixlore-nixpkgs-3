From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling for mingw doesn't find gcc DLLs
Date: Thu, 05 Apr 2018 16:18:36 +0000
Message-ID: <38451.c378992840@nixpkgs.nixlore.dev>
In-Reply-To: <38451@nixpkgs.nixlore.dev>
References: <38451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38451#issuecomment-378992840
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/issues/36947
Where even on native gcc libs are expected to be from glibc.lib which we copy from bootstrap tarball for some reason.

IIRC such inclusion masked problems in cross where gcc wouldn't search the right locations but kinda worked in native since glibc had (old, wrong) copies available. Not sure if that's what you're seeing, I'll add details later if I can find my notes about it :).
