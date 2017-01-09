From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: fix collision of binaries in outputs
Date: Mon, 09 Jan 2017 19:24:58 +0000
Message-ID: <21685.c271381531@nixpkgs.nixlore.dev>
In-Reply-To: <21685@nixpkgs.nixlore.dev>
References: <21685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21685#issuecomment-271381531
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there's a small catch.  Previously, adding `bind` into `buildInputs` made those utilities available, and now it doesn't anymore.  We might use `propagatedBuildOutputs`, though for now I'll just use more explicit specifications of dependencies, e.g. in c82baee8aca.
