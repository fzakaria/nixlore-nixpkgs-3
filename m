From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Prebuild /etc/passwd and /etc/group if possible
Date: Fri, 12 Jul 2019 18:30:38 +0000
Message-ID: <64594.c510987848@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594#issuecomment-510987848
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp, sure, happy to. Here's the problematic bit in current master: https://github.com/NixOS/nixpkgs/blob/215497e1e828108b87437822476f0da1fab0c934/nixos/modules/services/system/nscd.nix#L42-L45

Because this `users.users.nscd` declaration doesn't specify `uid`, the only way to ensure that the allocated UID remains stable on a given NixOS installation is to use `update-users-groups.pl` to check if a UID has previously been assigned to that user on that installation, and only allocate a new UID if it hasn't been set yet.

This PR detects that case, where at least one user has `uid == null`, and falls back to the existing `update-users-groups.pl` strategy to handle it. There are two ways to get this PR to work with the existing definition for `nscd`: either manually pick a UID and assign it to `users.users.nscd.uid` in your configuration, or set `services.nscd.enable = false`. Of course the latter option has bad consequences for most NixOS installations.

My other PR takes advantage of the fact that `nscd` does not _need_ a stable UID, and deletes the user definition entirely, which of course is another way to allow this PR to work.

Question: Do I need to document the constraints on when static `passwd`/`group` are possible, since that doesn't seem to have been clear? If so, where?
