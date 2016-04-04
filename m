From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdepim requires gnupg at runtime
Date: Mon, 04 Apr 2016 12:36:17 +0000
Message-ID: <5709.c205278786@nixpkgs.nixlore.dev>
In-Reply-To: <5709@nixpkgs.nixlore.dev>
References: <5709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5709#issuecomment-205278786
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not the maintainer, but I will comment briefly on KDE and Nixpkgs policies. KDE expects downstream distributions to do any integration that is required. In Nixpkgs, we try to provide the best experience for our users by default. In many cases, that means enabling "optional" dependencies by default. The correct solution in this case is to wrap KMail, setting PATH so that it can find gnupg.
