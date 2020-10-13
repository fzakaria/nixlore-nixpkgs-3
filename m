From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Tue, 13 Oct 2020 18:19:40 +0000
Message-ID: <38509.c707923821@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-707923821
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've prepared a PR - https://github.com/NixOS/nixpkgs/pull/100433 - that lifts this limit on kernels supporting altnames (which is 5.8+, from what I've managed to test).

Just for context: we need support for altnames, because all our container-setup & -cleanup scripts depend precisely on `ve-$containerName` to be available (which is not the case for containers with longer names, since the device's name might get mangled by systemd-nspawn).
