From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba: change options
Date: Sun, 07 Sep 2014 14:29:40 +0000
Message-ID: <3995.c54748253@nixpkgs.nixlore.dev>
In-Reply-To: <3995@nixpkgs.nixlore.dev>
References: <3995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3995#issuecomment-54748253
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1) configFile is described as for "internal use to pass filepath to samba pam module". Sound's like I shouldn't touch it...?

At the same time it is not used by anything, so it might be good to recycle this option.

> 2) configFile is a filepath, whereas configText is the text to dump into a filepath. So its not exactly the same.

A file path is better than having to copy the content of it in the nix-store, such as storing passwords.

> 3) What "setup file" do you mean? setupScript? (That doesn't make sense to me.)

I mean smb.conf

> @nbp, I tried using services.samba.configFile = pkgs.lib.mkForce pkgs.writeText "smb.conf" "some content" (with and without mkForce). Neither have any effect on /etc/samba/smb.conf.

After looking for occurences of configFile, I guess this is normal since it is not used.
