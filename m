From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Remove bash-ism in setup-hook.sh
Date: Mon, 07 Jul 2014 13:40:13 +0000
Message-ID: <3204.c48178953@nixpkgs.nixlore.dev>
In-Reply-To: <3204@nixpkgs.nixlore.dev>
References: <3204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3204#issuecomment-48178953
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setup hooks are only meant to be executed inside builders, where we supply our own exact version of bash. It's even documented it can be assumed to be bash. IMHO it's complicated to try to support more kinds of shells, and especially, it's pointless when we _can_ always use the same shell in builders, isn't it?
