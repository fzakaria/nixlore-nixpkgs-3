From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc module fails if private key missing
Date: Fri, 06 Feb 2015 07:03:39 +0000
Message-ID: <6195.c73192200@nixpkgs.nixlore.dev>
In-Reply-To: <6195@nixpkgs.nixlore.dev>
References: <6195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6195#issuecomment-73192200
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I dug a little deeper by adding an "echo $PATH" to the preStart and looking there. It looks like the module is using tinc-1.0.25 by default, which doesn't have a tinc command (only tincd).

pkgs.tinc_pre is the more recent tinc-1.1preae5b56c.
