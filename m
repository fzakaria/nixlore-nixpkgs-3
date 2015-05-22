From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: don't generate sshd keys with DSA or ECDSA algorithms by default
Date: Fri, 22 May 2015 12:20:13 +0000
Message-ID: <7939.c104647141@nixpkgs.nixlore.dev>
In-Reply-To: <7939@nixpkgs.nixlore.dev>
References: <7939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7939#issuecomment-104647141
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, don't think so. And that would be undesirable in itself because it would be stateful (which host keys get used in a particular configuration would depend on the previous state of the system).

The only clean way I see to deal with this sort of change is if we had a NixOS option to specify the desired compatibility level, e.g.
```
nixos.compatVersion = "14.12";
```
which would be emitted by `nixos-generate-config` at installation time, or by NixOps when it instantiates a machine. So if `compatVersion` is <= 14.12, the sshd module would enable DSA/ECDSA host keys, otherwise it would disable them. This could also be used for things like the default PostgreSQL version selected by the PostgreSQL module (which we similarly can't change at the moment).
