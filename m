From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Errors in hooks (such as postUnpack) get ignored
Date: Thu, 23 Apr 2015 15:29:56 +0000
Message-ID: <7524.c95625746@nixpkgs.nixlore.dev>
In-Reply-To: <7524@nixpkgs.nixlore.dev>
References: <7524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7524#issuecomment-95625746
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed lately ignored errors in some phases. This seems the source of the problem, thanks for finding it!

Suggestion: in this if-case we can just directly run the hook without any if, right? It seems only to propagate the error, but `-e` should do it for us I hope.
