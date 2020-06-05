From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bump mongodb-compass from 1.17 -> 1.21 (crashes on nixos-unstable)
Date: Fri, 05 Jun 2020 21:58:58 +0000
Message-ID: <88971.c639848201@nixpkgs.nixlore.dev>
In-Reply-To: <88971@nixpkgs.nixlore.dev>
References: <88971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88971#issuecomment-639848201
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, the issue is the sticky bit on `chrome-sandbox`. `dpkg-deb -x` tries to preserve permissions when extracting. See also https://github.com/NixOS/nixpkgs/issues/89482
