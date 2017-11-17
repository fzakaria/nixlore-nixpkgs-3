From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for how to create patch files
Date: Fri, 17 Nov 2017 20:41:22 +0000
Message-ID: <31684.c345359776@nixpkgs.nixlore.dev>
In-Reply-To: <31684@nixpkgs.nixlore.dev>
References: <31684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31684#issuecomment-345359776
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch header is optional. The problem with your patch is that by default file names are expected to be prefixed with one arbitrary directory, e.g. `a/foo.txt`, not just `foo.txt`.

I'd recommend this method of generating patches:
```
cd some-dir/with/files
git init
git add . # or "git add some-file" if there is a lot of files and directories here
edit some files
git diff > ../changes.patch
```
