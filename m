From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Fri, 21 Sep 2018 06:19:38 +0000
Message-ID: <32045.c423426075@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-423426075
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR implements the LIRC recommended way. The [lirc sources](https://sourceforge.net/p/lirc/git/ci/master/tree/systemd/) itself provides service and socket files and the histroy tells us, that systemd was integrated with 0.9.1 (2014).
I configured the system as described in http://www.lirc.org/html/configuration-guide.html . It works fine, except restarting/stopping the service. On my side RuntimeDirectoryPreserve would fix that issue.
Bens issue seems to be an other.
