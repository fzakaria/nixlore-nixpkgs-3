From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs tarball: using ag alias breaks eval-release.nix check
Date: Wed, 01 Aug 2018 17:34:44 +0000
Message-ID: <44299.c409657844@nixpkgs.nixlore.dev>
In-Reply-To: <44299@nixpkgs.nixlore.dev>
References: <44299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44299#issuecomment-409657844
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 had a good point about rejecting aliases during build checks: a badly written alias change could break nixpkgs for everyone, and we'd never know it until after everything was released. This is part of the reason the alias disabling check hasn't been deployed yet: I'm concerned about the potential problems this strictness will cause, and am less clear on the actual value of prohibiting aliases during normal evaluation. The reason I have only just now said so is due to my recovery from surgery.
