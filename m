From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] postfix: 3.3.3 -> 3.3.4
Date: Thu, 04 Apr 2019 21:00:09 +0000
Message-ID: <58680.c480061772@nixpkgs.nixlore.dev>
In-Reply-To: <58680@nixpkgs.nixlore.dev>
References: <58680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58680#issuecomment-480061772
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure on aarch64 seems looks like this postfix version doesn't know about linux 5  yet:
```
ATTENTION: Unknown system type: Linux 5.0.2
```
My guess it's related to using an older version of autotools. So postfix might not compile on systems running a linux 5 kernel, maybe on x86 as well. But that shouldn't keep us from merging because the same issue is likely to occur with postfix 3.3.3.
