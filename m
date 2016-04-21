From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Thu, 21 Apr 2016 21:14:40 +0000
Message-ID: <14860.c213116967@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-213116967
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @edolstra , adding additional `mk*Option` is a bad idea, and replacing `mkEnableOption` by the simple `mkOption` with a proper type sounds like a better approach to me.

In https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-212939207 I will suggest that you rename `package` to `descriptionPackage`.  On the other hand the option declaration _should not_ depend on options definitions.  Thus `descriptionPackage` should default to one version of the package, and not one set by whatever option.

I do not understand what `packages` is supposed to be used for.
