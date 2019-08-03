From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sat, 03 Aug 2019 19:27:41 +0000
Message-ID: <65802.c517948833@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517948833
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK.  All of the logs are basically the same:
```
Fontconfig error: Cannot load default config file
#
# There is insufficient memory for the Java Runtime Environment to continue.
# Native memory allocation (malloc) failed to allocate 24 bytes for AllocateHeap
# An error report file with more information is saved as:
# /build/hs_err_pid10643.log
#
# Can't open file to dump replay data. Error: Cannot allocate memory
```
Note that this machine had at least roughly 16G _free_ RAM for the whole duration of the tests.  EDIT: well, in most of the logs the allocated chunk is larger, but that's probably an irrelevant detail.
