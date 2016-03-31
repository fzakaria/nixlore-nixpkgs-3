From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix configureFlags #14256
Date: Thu, 31 Mar 2016 17:26:25 +0000
Message-ID: <14343.c204037655@nixpkgs.nixlore.dev>
In-Reply-To: <14343@nixpkgs.nixlore.dev>
References: <14343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14343#issuecomment-204037655
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$(out)` is a hack that only works if the value is going through a Makefile (so it's expanded by GNU make). IMHO we should just remove all usages of that in nixpkgs.
