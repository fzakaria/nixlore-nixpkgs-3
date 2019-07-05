From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: fix LUA_{PATH,CPATH}
Date: Fri, 05 Jul 2019 08:09:22 +0000
Message-ID: <64174.c508671950@nixpkgs.nixlore.dev>
In-Reply-To: <64174@nixpkgs.nixlore.dev>
References: <64174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64174#issuecomment-508671950
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken by #63108.  Unfortunately this PR isn't a full fix, because it doesn't address dependency propagation, in particular some lua dependencies of `http` are missing.
