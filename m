From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Tue, 01 May 2018 07:22:23 +0000
Message-ID: <39665.c385615195@nixpkgs.nixlore.dev>
In-Reply-To: <39665@nixpkgs.nixlore.dev>
References: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665#issuecomment-385615195
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So specifically enabling networkmanager didn't fix anything.  Copying resolv.conf into the chroot didn't fix the issue either.  It turns out that nixos-enter regenerates the resolv.conf every time it's called

https://user-images.githubusercontent.com/5723368/39464961-d1d0e7de-4cdd-11e8-883b-25428c571ff4.PNG

https://user-images.githubusercontent.com/5723368/39464997-ffb66cbe-4cdd-11e8-8315-7e8cfb28f999.PNG

edit: I retested the commands from the pics above with an external network adapter instead of a natted one.  Same result.
