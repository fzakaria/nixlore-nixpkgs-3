From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Wed, 12 Oct 2016 08:55:42 +0000
Message-ID: <14404.c253156986@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-253156986
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's certainly an inconvenience having the names clash like that. Changing the `vulkan` haskell package to reference `vulkan-loader` in `extra-libraries` might break things for non-nix builds. On the other hand, it prevents haskell-modules from working out of the box, that can be tweaked in configuration-general.nix though to reference `vulkan-loader` instead.

The name of this package isn't too important to me as long as it has an alias which isn't `vulkan`.

@corngood given that you seem to be driving this at the moment it might make sense for me to close this PR and for you to open one with your changes. Would this be OK?
