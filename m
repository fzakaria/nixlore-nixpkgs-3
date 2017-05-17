From: "aptlin" <aptlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gensim: added Gensim 2.1.0 and related tools
Date: Wed, 17 May 2017 09:48:28 +0000
Message-ID: <25804.c302041786@nixpkgs.nixlore.dev>
In-Reply-To: <25804@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804#issuecomment-302041786
X-GitHub-Login: aptlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, Travis CI on OS X [seems to fail](https://s3.amazonaws.com/archive.travis-ci.org/jobs/232502448/log.txt?X-Amz-Expires=30&X-Amz-Date=20170517T093903Z&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIAJRYRXRSVGNKPKO5A/20170517/us-east-1/s3/aws4_request&X-Amz-SignedHeaders=host&X-Amz-Signature=fa77e78f1b20f624a14e293298bdf5b8b3f4e3f1264245e32ead3653b5ec57de) due to the following error:
```
pyemd/emd.cpp:458:10: fatal error: 'vector' file not found
```
Do you think we should try to fix it by specifying `GCC_INSTALL_HOME`? 
See a similar question discussed here: https://github.com/ysshao/LLVM-Tracer/issues/7

I have also updated the recipe for **smart_open**, which build failed because it's dependency, boto, is tailored to Python2 and decided to try to fix it by replacing boto with boto3.

I have also changed the doCheck boolean for **selectors** in the recipy for pyro4.
