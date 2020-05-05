From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: move systemd-provided NSS modules to systemd module
Date: Tue, 05 May 2020 18:10:42 +0000
Message-ID: <86940.c624219459@nixpkgs.nixlore.dev>
In-Reply-To: <86940@nixpkgs.nixlore.dev>
References: <86940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86940#issuecomment-624219459
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir as written in https://github.com/NixOS/nixpkgs/pull/86940#discussion_r420095992, I'd really prefer to make the user explicitly force `system.nssModules` to `[]` if he really wants to disable nscd - as loading custom modules without nscd doesn't work anyways.

However, I wanted to keep the existing behaviour while moving things around, and plan to address this in a future PR.
