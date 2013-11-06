From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Wed, 06 Nov 2013 11:23:06 +0000
Message-ID: <1157.c27864781@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27864781
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. I have a new idea. Could you please apply [this patch](https://github.com/peti/nixpkgs/commit/bf98592a3116cb6f09fa04aefc27aa65370b045b.patch) to a fresh version of Nixpkgs and try building GHC one more time?

In case the build does _not_ succeed, please look for a line

```
checking Mac OS X deployment target... 
```

in the `./configure` output from GHC. What does that line say?
