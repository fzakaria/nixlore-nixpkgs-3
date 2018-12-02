From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: can't edit user profile
Date: Sun, 02 Dec 2018 10:41:28 +0000
Message-ID: <10025.c443497701@nixpkgs.nixlore.dev>
In-Reply-To: <10025@nixpkgs.nixlore.dev>
References: <10025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10025#issuecomment-443497701
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if it were best-effort, I do not think manipulation file on the computer and then rebuilding is a good idea, there are just too many things that cannot be handled IMO:

- The configuration can change but not yet be rebuilt, changing accounts would apply the other changes as well.
- `/etc/nixos` can be read-only network mount.
- The user might want to track the changes in version control.
- The config is more than just setting of nested attributes.

The only way to make configuration.nix machine-editable is if strong limitations on the syntax are enforced by something like `visudo`.
