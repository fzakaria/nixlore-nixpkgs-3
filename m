From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hledger: initial web/api services
Date: Sun, 20 May 2018 14:41:51 +0000
Message-ID: <40777.c390487606@nixpkgs.nixlore.dev>
In-Reply-To: <40777@nixpkgs.nixlore.dev>
References: <40777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40777#issuecomment-390487606
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, this clearly doesn't make sense to run as a system-wide service. The systemd services should be under ```systemd.user.services``` instead and could be a "hledger-web@.service" user services which takes a path as a parameter.
