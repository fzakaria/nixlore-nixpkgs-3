From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Login prompt appears over the status text while loading
Date: Mon, 14 Oct 2013 10:46:29 +0000
Message-ID: <1074.c26247549@nixpkgs.nixlore.dev>
In-Reply-To: <1074@nixpkgs.nixlore.dev>
References: <1074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1074#issuecomment-26247549
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by ordering getty@.service after multi-user.target, but that has the downside that it may take a long time for the login prompt to appear.
