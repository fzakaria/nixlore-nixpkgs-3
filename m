From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/activation: use nixos-init during activation to deduplicate logic
Date: Thu, 04 Jun 2026 11:55:58 +0000
Message-ID: <527922.c4621896710@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922#issuecomment-4621896710
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260604115558.VtWovMJ_eKW_ewmqpdQGrxXyRmwHWV00YO39wTmWF1s@z>

> Why don't we make bootspec a part of these other systems (e.g. containers)? I don't see a reason to introduce this separate nixos-init.json

Mainly because bootspec requires things like a kernel, which we don't have for containers. So technically the bootspec wouldn't be valid.
