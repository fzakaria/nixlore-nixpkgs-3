From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: change default superuser
Date: Wed, 31 Aug 2016 09:35:41 +0000
Message-ID: <18144.c243711329@nixpkgs.nixlore.dev>
In-Reply-To: <18144@nixpkgs.nixlore.dev>
References: <18144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18144#issuecomment-243711329
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be better to make the user name conditional on `system.stateVersion` (i.e. use `root` if it's less than 16.09, otherwise `postgres`).
