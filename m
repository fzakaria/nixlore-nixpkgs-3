From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Mon, 08 Aug 2016 07:02:33 +0000
Message-ID: <17494.c238156716@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-238156716
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One concern that I have is that building massive projects like Chromium can eat all the RAM with tmpfs because Nix creates build directories in `/tmp`. My proposed solution is to change that to `/var/tmp`.
