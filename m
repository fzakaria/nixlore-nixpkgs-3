From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: fix pre start script
Date: Mon, 13 Aug 2018 12:46:04 +0000
Message-ID: <44979.c412505670@nixpkgs.nixlore.dev>
In-Reply-To: <44979@nixpkgs.nixlore.dev>
References: <44979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44979#issuecomment-412505670
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had one problem, the `cp -r` created a directory at the wrong path : 
`conf/locale/locale` instead of `conf/locale`
Also the `mkdir` seems redundant as cp can create it
