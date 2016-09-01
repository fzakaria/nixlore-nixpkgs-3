From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: write our hostname to /etc/hosts
Date: Thu, 01 Sep 2016 09:53:41 +0000
Message-ID: <18183.c244031886@nixpkgs.nixlore.dev>
In-Reply-To: <18183@nixpkgs.nixlore.dev>
References: <18183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18183#issuecomment-244031886
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the job of `nss_myhostname` (https://www.freedesktop.org/software/systemd/man/nss-myhostname.html) to ensure that the local hostname always resolves. Unlike a static `/etc/hosts` entry, it will return an IP address on the local network if available and fall back to 127.0.0.1 or ::1 otherwise.
