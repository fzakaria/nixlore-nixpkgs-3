From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Tue, 09 Aug 2016 06:49:04 +0000
Message-ID: <16391.c238468333@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-238468333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, xorg font server has been obsoleted for ages by fontconfig. TeX Live does depend on fontconfig so I'd hope it doesn't X for fonts (and I suspect primarily they've got their own way anyway).

Now that I look at this PR, I have `lesstif` in parameters but it isn't passed down to any package so it doesn't even get evaluated :-) EDIT: it is the same before this PR as well.
