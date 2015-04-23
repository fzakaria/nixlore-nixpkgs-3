From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Errors in hooks (such as postUnpack) get ignored
Date: Thu, 23 Apr 2015 15:36:57 +0000
Message-ID: <7524.c95627395@nixpkgs.nixlore.dev>
In-Reply-To: <7524@nixpkgs.nixlore.dev>
References: <7524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7524#issuecomment-95627395
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc author @edolstra. From a quick skim, `runOneHook` is also a problem. But it seems fixable &ndash; in any case, I think we can always first run the command separately and then run `if` on `$?`.
