From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: update to v3.14.10
Date: Mon, 03 Nov 2014 03:58:10 +0000
Message-ID: <4693.c61438413@nixpkgs.nixlore.dev>
In-Reply-To: <4693@nixpkgs.nixlore.dev>
References: <4693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4693#issuecomment-61438413
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you updated to 3.14.10, did you fix the binary blob printer driver? It was broken by 3.14.6, which is why I never updated Nixpkgs past 3.14.4. (I never had time to fix it.) @flosse Does your printer require the binary driver?

In general, **hplip should not ever be updated unless you can test the binary driver**. Most of the new printers require it, so updating won't add support for new printers unless it works, and it will break things for existing users otherwise.
