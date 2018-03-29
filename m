From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: allow sending mail when using opensmtpd
Date: Thu, 29 Mar 2018 23:44:52 +0000
Message-ID: <38067.c377405352@nixpkgs.nixlore.dev>
In-Reply-To: <38067@nixpkgs.nixlore.dev>
References: <38067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38067#issuecomment-377405352
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both approaches have their benefits.

I personally prefer to not leak NixOS specific paths into nixpkgs (the packages). Sometimes it doesn't really matter, other times it makes packages break on non-NixOS. By the way, [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/network-filesystems/kbfs.nix#L50) you can see the $PATH approach implemented in the kbfs NixOS module. Does mdadm work with sendmail PATH lookup and something like ```path = [ "/run/wrappers" "/run/current-system/sw/bin" ];``` in the systemd service definition?
