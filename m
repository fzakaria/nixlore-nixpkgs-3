From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add normal theme support for slim and slimlock
Date: Wed, 05 Feb 2014 13:06:04 +0000
Message-ID: <1682.c34163755@nixpkgs.nixlore.dev>
In-Reply-To: <1682@nixpkgs.nixlore.dev>
References: <1682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1682#issuecomment-34163755
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra The problem is that slim's theme is set during services.xserver.displayManager.job, but slimlock can be executed anytime, so we have to do smth like "wrapProgram" to set it's variables during "runtime". But the way to get the chosen theme to it, is to set it as arg. So when we set them at nix configuration, we have to set it to slimlock too. And I didn't invent some other solution, to provide so.
