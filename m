From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install doesn't ask for root password anymore
Date: Wed, 21 Sep 2016 13:00:11 +0000
Message-ID: <18808.c248604756@nixpkgs.nixlore.dev>
In-Reply-To: <18808@nixpkgs.nixlore.dev>
References: <18808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18808#issuecomment-248604756
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it should be:

`[ "$(chroot $mountPoint '[-x /var/setuid-wrappers/passwd ] && echo true') = true ]`

or something similar. cc @obadz
