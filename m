From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Thu, 15 Aug 2019 23:17:27 +0000
Message-ID: <23018.c521829735@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-521829735
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that Apple fixed that around MacOS 10.12. Could someone test on 10.11:
>
> ```
> cat > definitely_a_bash.sh <<EOF
> #!/usr/bin/env bash
> echo "Called with \$*"
> bash "\${@}"
> EOF
> 
> cat > script.sh <<EOF
> #!./definitely_a_bash.sh
> echo 'Hello world!'
> EOF
> 
> chmod +x script.sh definitely_a_bash.sh
> ./script.sh
> ```
I am on MacOS 10.12 and this does indeed work. But not all wrappers seem to work, see for example https://github.com/NixOS/nixpkgs/issues/65351
