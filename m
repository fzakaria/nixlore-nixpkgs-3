From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.10.0 -> 0.12.0
Date: Thu, 27 Oct 2016 18:04:09 +0000
Message-ID: <19903.c256723188@nixpkgs.nixlore.dev>
In-Reply-To: <19903@nixpkgs.nixlore.dev>
References: <19903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19903#issuecomment-256723188
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, it works (at least against 16.09).  I can resubmit this pull request against 16.09 instead if it doesn't work against master for some reason.  Or we can try to fix it against master.

In order to make it work you can't run sysdig-probe-loader yourself, instead you need to load the sysdig kernel module via the boot.extraKernelModules option.  Here is my config for an example:

https://github.com/carlsverre/nixos-configuration/blob/master/stained.nix#L13
