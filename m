From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell generic-builder: clean before configuring.
Date: Tue, 02 Aug 2016 18:35:10 +0000
Message-ID: <17439.c236999226@nixpkgs.nixlore.dev>
In-Reply-To: <17439@nixpkgs.nixlore.dev>
References: <17439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17439#issuecomment-236999226
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I  agree with @bennofs. We cannot run "clean" unconditionally because release tarballs sometimes contain architecture-independent files in `dist` (like happy parsers, etc.) that we would erase during the clean stage. `filterSource` is a much better solution for this issue.
