From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam unable to detect OS (NixOS)
Date: Sat, 29 Jun 2019 09:47:36 +0000
Message-ID: <63839.c506944372@nixpkgs.nixlore.dev>
In-Reply-To: <63839@nixpkgs.nixlore.dev>
References: <63839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63839#issuecomment-506944372
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They actually do fall back but our `lsb_release` doesn't support any files besides deprecated `/etc/lsb-release`. We had a discussion before about correctness of providing `lsb_release` on NixOS but I think we could do that, just print some error when supported LSB version is requested. Maybe we could steal Debian's modern `lsb_release` implementation - I think they even use `/etc/os-release`.
