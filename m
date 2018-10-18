From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM gone in 18.09?
Date: Thu, 18 Oct 2018 13:02:28 +0000
Message-ID: <47760.c430999632@nixpkgs.nixlore.dev>
In-Reply-To: <47760@nixpkgs.nixlore.dev>
References: <47760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47760#issuecomment-430999632
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK no, but I did a quick search inspired by the screenshot you posted, and it looks like:
 - Plasma uses powerdevil for PM
 - powerdevil is enabled by the plasma module only if [powerManagement.enable](https://nixos.org/nixos/options.html#powermanagement.enable) is set to true. So that might be a good next thing to try…

And perhaps to have the plasma module set that option by default, if it is indeed what's missing for it to work for you.
