From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 08:13:26 +0000
Message-ID: <39329.c416150501@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416150501
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should *not* depend on `stateVersion` because that's not what `stateVersion` is for. `stateVersion` is for cases where there is mutable state on disk (like PostgreSQL databases) that cannot be migrated easily. It does not mean "change option defaults to whatever was the case in NixOS version <X>".
