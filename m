From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Sat, 29 Jul 2017 08:31:31 +0000
Message-ID: <27105.c318813803@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-318813803
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth will resulting `hosts` be overwritten with every `nixos-rebuild`? If so, it will silently destroy configurations and make system less predictable for forgetful user.

If it will be switched by something like `networking.hostsMutable` and will be `false` by default, it should be fine with most users. Also maybe if set to `true` then `hosts` should not be managed by nix at all.

I am against including it into this PR as it seems an entirely different feature to me.
