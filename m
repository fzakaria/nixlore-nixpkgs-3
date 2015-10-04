From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Sun, 04 Oct 2015 05:35:53 +0000
Message-ID: <10127.c145319182@nixpkgs.nixlore.dev>
In-Reply-To: <10127@nixpkgs.nixlore.dev>
References: <10127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10127#issuecomment-145319182
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this. The issue is that the ZFS storage driver makes calls to the zfs binary which doesn't exist in the systemd $PATH when this is started.
