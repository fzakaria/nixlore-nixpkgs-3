From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bad doc output
Date: Tue, 19 Apr 2016 16:46:24 +0000
Message-ID: <14782.c212011482@nixpkgs.nixlore.dev>
In-Reply-To: <14782@nixpkgs.nixlore.dev>
References: <14782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14782#issuecomment-212011482
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'll have to change it a bit. Further testing revealed that the reordering of `preConfigure` caused problems in packages that contain `cd some/other/path` within it, and that happens relatively commonly in nixpkgs.
