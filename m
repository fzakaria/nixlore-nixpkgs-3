From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env silently collides propagated-user-env-packages
Date: Fri, 02 Feb 2018 09:54:06 +0000
Message-ID: <30775.c362539626@nixpkgs.nixlore.dev>
In-Reply-To: <30775@nixpkgs.nixlore.dev>
References: <30775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30775#issuecomment-362539626
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While improving/changing the handling of qt deps solves the immediate concern, if I'm understanding correctly there is still the issue of conflicts in propagated-user-env-packages being silently ignored.

As my questions above hint, I think this is a bug and attempts to install packages with such conflicts should be an error.  Especially if the result is (likely) broken anyway.
