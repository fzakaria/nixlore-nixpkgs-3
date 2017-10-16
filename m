From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS testing framework does not log stdout
Date: Mon, 16 Oct 2017 18:35:39 +0000
Message-ID: <30478.c336987627@nixpkgs.nixlore.dev>
In-Reply-To: <30478@nixpkgs.nixlore.dev>
References: <30478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30478#issuecomment-336987627
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intentional, because stdout can be used by the caller (e.g. `my $output = $machine->succeed("...")`). So it shouldn't be redirected to a log.
