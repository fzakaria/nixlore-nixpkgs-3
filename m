From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramSwap.enable doesn't work with nixos-rebuild build-vm
Date: Thu, 10 Feb 2022 06:55:11 +0000
Message-ID: <86061.c1034558269@nixpkgs.nixlore.dev>
In-Reply-To: <86061@nixpkgs.nixlore.dev>
References: <86061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86061#issuecomment-1034558269
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. The nixos module system doesn't allow inspecting the "previous" value of an option "before" overriding it, so you'd have to... um... let's see... I guess introduce a second "real" swap devices option, which normally gets set to a copy of the user-visible one, and have the vm code override that with a filtered copy instead.
