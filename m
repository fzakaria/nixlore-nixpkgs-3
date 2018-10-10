From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mu doesn't contain the binaries msg2pdf or mug
Date: Wed, 10 Oct 2018 18:02:20 +0000
Message-ID: <48005.c428671569@nixpkgs.nixlore.dev>
In-Reply-To: <48005@nixpkgs.nixlore.dev>
References: <48005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48005#issuecomment-428671569
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mu is built without mug by default. You can do an override: `mu.override { withMug = true; }` (it will ask you to add a security exception for `webkitgtk` also). When you do that, then `msg2pdf` and `mug` should appear in `bin/`.
