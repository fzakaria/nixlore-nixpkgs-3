From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has gid-uid collisions in modules/misc/ids.nix
Date: Sat, 23 Aug 2014 12:41:01 +0000
Message-ID: <3727.c53151773@nixpkgs.nixlore.dev>
In-Reply-To: <3727@nixpkgs.nixlore.dev>
References: <3727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3727#issuecomment-53151773
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a policy that if there are users and groups with the same name, the uid should equal the gid. Hence the big fat warning in `ids.nix`:

```
# When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
```
