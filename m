From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: new option for specifying `printers.conf` declaratively.
Date: Thu, 29 Jun 2017 01:52:01 +0000
Message-ID: <23684.rc124696611@nixpkgs.nixlore.dev>
In-Reply-To: <23684.rc124128083@nixpkgs.nixlore.dev>
References: <23684@nixpkgs.nixlore.dev> <23684.rc124128083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23684#discussion_r124696611
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -305,6 +321,16 @@ in
>                  [ -L "$i" ] && rm "$i"

This line is not part of the changeset. Is there any reason you mention this as part of this PR?

according to <https://ss64.com/bash/rm.html>:

> The rm command accepts the -- option which will cause it to stop processing flag options from that point forward.
> This allows the removal of file names that begin with a dash -.
> rm -- -filename
> Alternatively use an absolute or relative path reference.
> rm /home/user/-filename
> rm ./-filename

As I understand it, the `--` add no value here as `i` will always be filled with an absolute path of the form `/var/lib/cups/*`.
