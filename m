From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: mark compileprocess as timeconsuming
Date: Thu, 07 Feb 2019 12:10:08 +0000
Message-ID: <54548.c461394322@nixpkgs.nixlore.dev>
In-Reply-To: <54548@nixpkgs.nixlore.dev>
References: <54548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54548#issuecomment-461394322
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally think we might utilize this or similar annotations a bit more and in future it could be better utilized by the runner.  It's quite some difference: start a dozen compiler builds on a machine at once or a dozen simple builds.  It commonly happens in practice that we rebuild many versions of ghc at once (for example).  It may cause issues with RAM as well, especially if many of those builds don't respect system load (though we might be able to fix that by cgroups).  Perhaps if we found a good way around almost all the problems without using explicit annotations...
