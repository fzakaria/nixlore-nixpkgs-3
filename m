From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QTTools' qcollectiongenerator broken by wrapper
Date: Mon, 05 Jun 2017 18:17:16 +0000
Message-ID: <26407.c306263274@nixpkgs.nixlore.dev>
In-Reply-To: <26407@nixpkgs.nixlore.dev>
References: <26407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26407#issuecomment-306263274
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit 775531c by @periklis breaks $dev/bin/qcollectiongenerator because it is wrapped in the installPhase around $out/bin/qcollectiongenerator, before both files are moved to $dev.

Wrapping must happen during `fixupPhase.`

However, in #26336, I am removing all the Qt wrappers anyway.
