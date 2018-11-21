From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups.pl: create intermediate home directories as 0755
Date: Wed, 21 Nov 2018 16:28:40 +0000
Message-ID: <50857.c440728087@nixpkgs.nixlore.dev>
In-Reply-To: <50857@nixpkgs.nixlore.dev>
References: <50857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50857#issuecomment-440728087
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if really we should fix this in NixOS or leave it up to the user to make sure the access is right. We don't really know, what the intention of the users is in that case. The upper directory could be also owned by the user itself.

A simple fix could be a user could apply is:
```nix
systemd.tmpfiles.rules = [
  "d /some/home 0755 root root"
];
```
