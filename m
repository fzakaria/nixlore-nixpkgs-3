From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-options-doc: fix string context issues
Date: Wed, 01 Apr 2020 18:24:13 +0000
Message-ID: <73966.c607415498@nixpkgs.nixlore.dev>
In-Reply-To: <73966@nixpkgs.nixlore.dev>
References: <73966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73966#issuecomment-607415498
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change causes a giant `options.xml.drv` file to be generated (#83863). Aside from that, this fix seems wrong since `options.xml` shouldn't depend on derivations to begin with! After all, it can things to be built that wouldn't otherwise be built. (This is why we have `literalExample`, BTW.)
