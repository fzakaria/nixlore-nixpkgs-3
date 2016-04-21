From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre library is built without UTF8 support
Date: Thu, 21 Apr 2016 03:14:51 +0000
Message-ID: <14830.c212713638@nixpkgs.nixlore.dev>
In-Reply-To: <14830@nixpkgs.nixlore.dev>
References: <14830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14830#issuecomment-212713638
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti My apologies, I am getting the same output but it turned out pandoc was picking up libpcre from the host system (RHEL) via `LD_LIBRARY_PATH` defined in the script I use to build R packages. I have only used statically linked pandoc before so I didn't expect it to be a problem. Unsetting the variable fixed the issue.
