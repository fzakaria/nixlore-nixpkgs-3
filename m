From: "aptlin" <aptlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spacy: added Explosion AI spaCy, thinc and related tools
Date: Wed, 17 May 2017 11:14:28 +0000
Message-ID: <25791.c302059496@nixpkgs.nixlore.dev>
In-Reply-To: <25791@nixpkgs.nixlore.dev>
References: <25791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25791#issuecomment-302059496
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, 

Travis CI on OS X [seems to fail again](https://s3.amazonaws.com/archive.travis-ci.org/jobs/233179915/log.txt?X-Amz-Expires=30&X-Amz-Date=20170517T111510Z&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIAJRYRXRSVGNKPKO5A/20170517/us-east-1/s3/aws4_request&X-Amz-SignedHeaders=host&X-Amz-Signature=34305ab7ba255b265125f15e65ad264eb2a63e6dfb946c384264d43a85ae0c57) due to the same error as in https://github.com/NixOS/nixpkgs/pull/25804:
```
pyemd/emd.cpp:458:10: fatal error: 'vector' file not found
```
Similarly, do you think we should try to fix it by specifying GCC_INSTALL_HOME?
See a similar question discussed here: ysshao/LLVM-Tracer#7

Is there a deeper problem with how clang c++ headers are treated in the OS X build of Nix? Shall I file an issue?
