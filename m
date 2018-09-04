From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: allow prestart to create directories
Date: Tue, 04 Sep 2018 14:13:23 +0000
Message-ID: <42537.c418382401@nixpkgs.nixlore.dev>
In-Reply-To: <42537@nixpkgs.nixlore.dev>
References: <42537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42537#issuecomment-418382401
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you have a `chmod 770` beneath `mkdir`, sorry I did not see it.
`chown transmission:transmission` instead of `chgrp` looks like the way to go then.
