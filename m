From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in multiple-output derivations
Date: Mon, 13 May 2013 13:56:19 +0000
Message-ID: <529.c17812898@nixpkgs.nixlore.dev>
In-Reply-To: <529@nixpkgs.nixlore.dev>
References: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529#issuecomment-17812898
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't strip symlinks. It's sensible to even have symlinks to libs from other store paths (like the result of some buildEnv). Then you would try to modify something you shouldn't.
