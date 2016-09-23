From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity vanilla doesn't support virtualbox guestadditions but nixos tries to install them anyway
Date: Fri, 23 Sep 2016 21:28:22 +0000
Message-ID: <18892.c249306832@nixpkgs.nixlore.dev>
In-Reply-To: <18892@nixpkgs.nixlore.dev>
References: <18892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18892#issuecomment-249306832
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Virtualbox is unsupported on the stock grsec kernel.

The reason why the nixos grsec module doesn't assert non-virtualbox support is that it's designed to be somewhat kernel agnostic (i.e., to accommodate a custom kernel that might be configured to support virtualbox).

I'll look into adding checks on the kernel config so that you'll get a warning or build failure when combining virtualbox with a non-virtualbox capable grsec kernel.
