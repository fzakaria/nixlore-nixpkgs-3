From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use Open Watcom to build VirtualBox BIOS
Date: Tue, 28 Apr 2020 10:02:39 +0000
Message-ID: <85772.c620507566@nixpkgs.nixlore.dev>
In-Reply-To: <85772@nixpkgs.nixlore.dev>
References: <85772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85772#issuecomment-620507566
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `enableAltBiosSources` can be understood the wrong way as well.

What about just making the `--with-ow-dir=` option conditional on `( open-watcom-bin != null)`, and add a comment

```
> # if not passed, virtualbox will fall back to use the shipped alternative sources (assembly)
```

(as per https://www.virtualbox.org/ticket/12011#comment:3)
