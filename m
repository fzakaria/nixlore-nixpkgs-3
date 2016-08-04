From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 18:36:38 +0000
Message-ID: <17460.c237643556@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237643556
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ grep -b vycrgv9bbaawvfz69lac6avl860yg15h-chromium-52.0.2743.116 ./chrome-sandbox 
$ ./chrome-sandbox 
Usage: ./chrome-sandbox <renderer process> <args...>
```
Looks like the sandbox does not have any reference to Chrome's `$out` and takes the rendering process as an argument. Should be relatively easy to factor out as a separate output and package a NixOS module this so that it's SUID.
