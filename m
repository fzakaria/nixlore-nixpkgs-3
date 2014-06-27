From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EDIT: nixos/stage-2-init: add systemdFlags option
Date: Fri, 27 Jun 2014 13:34:22 +0000
Message-ID: <3105.c47343573@nixpkgs.nixlore.dev>
In-Reply-To: <3105@nixpkgs.nixlore.dev>
References: <3105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3105#issuecomment-47343573
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is the NixOS stage 2 script invoked? It should be done using "exec", otherwise it will run as PID > 1 (and so will systemd).
