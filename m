From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: New installer note on unattended installs
Date: Sat, 18 Aug 2018 17:08:59 +0000
Message-ID: <45215.rc211081179@nixpkgs.nixlore.dev>
In-Reply-To: <45215.patch.05d85a267fdc@nixpkgs.nixlore.dev>
References: <45215@nixpkgs.nixlore.dev> <45215.patch.05d85a267fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45215#discussion_r211081179
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -326,10 +326,11 @@ Retype new UNIX password: ***
>      </screen>
>      <note>
>       <para>
> -      To prevent the password prompt, set
> +      During unattanded installations, ie. with the option

`s/unattanded/unattended/`

* * *

"ie." would mean "During unattended installations, *in other words* with the option [mutableUsers = false][...]".

This may be fine, though "unattended installation" does not (forcibly) imply "mutableUsers = false".

What do you think of:

> During unattended installations, where no root password is expected to be given interactively, it is possible to use [...]

This, though, loses the `mutableUsers = false` hint, but makes the statement more global; It is just as well possible to want a `mutableUser = true` installation be installed unattended, right?

Feel free to consider other alternatives, including and excluding the configuration hints.
