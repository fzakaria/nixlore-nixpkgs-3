From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing VM Installer Tests
Date: Wed, 08 Apr 2015 09:30:24 +0000
Message-ID: <7252.c90860527@nixpkgs.nixlore.dev>
In-Reply-To: <7252@nixpkgs.nixlore.dev>
References: <7252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7252#issuecomment-90860527
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, so the problem is that we have a default value which is different in function of the architecture that we are targeting.

So, I guess the simple solution is to move the `default = builtins.currentSystem;` to the config part as a `mkOptionDefault builtins.currentSystem`.  Still note that both might still differ if we do not remove the hashes of packages when generating the documentation.

Update: mkDefault -> mkOptionDefault
