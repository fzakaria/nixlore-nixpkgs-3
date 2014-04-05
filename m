From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x32 abi in future?
Date: Sat, 05 Apr 2014 18:43:05 +0000
Message-ID: <1579.c39647113@nixpkgs.nixlore.dev>
In-Reply-To: <1579@nixpkgs.nixlore.dev>
References: <1579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1579#issuecomment-39647113
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only significant difference against x86_64 are 4-byte pointers (and "long" C type), which can increase speed due to saving cache space (but that IMO depends on particular case a lot). It's speculated that VMs like python and haskell would have larger benefits, as they maintain lots of pointers. I could find almost no benchmarks, though (e.g. a few days ago someone using it on debian wrote it is faster, but this is all quite vague).
