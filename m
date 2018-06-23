From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/release/functions.sh not all jar files have a manifest
Date: Sat, 23 Jun 2018 22:45:49 +0000
Message-ID: <16409.c399715407@nixpkgs.nixlore.dev>
In-Reply-To: <16409@nixpkgs.nixlore.dev>
References: <16409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16409#issuecomment-399715407
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the patch is:
```
16,20c16,18
<     if [ -e $input ]; then
<       # http://docs.oracle.com/javase/7/docs/technotes/guides/jar/jar.html#Notes_on_Manifest_and_Signature_Files
<       (head -n 1 $input && tail -n +2 $input | sort | grep -v '^\s*$') > $input-tmp
<       mv $input-tmp $input
<     fi
---
>     # http://docs.oracle.com/javase/7/docs/technotes/guides/jar/jar.html#Notes_on_Manifest_and_Signature_Files
>     (head -n 1 $input && tail -n +2 $input | sort | grep -v '^\s*$') > $input-tmp
>     mv $input-tmp $input
```
and seems to still apply, though I haven’t checked its validity.
