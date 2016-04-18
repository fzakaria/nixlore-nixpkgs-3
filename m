From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bad doc output
Date: Mon, 18 Apr 2016 06:57:14 +0000
Message-ID: <14782.c211233175@nixpkgs.nixlore.dev>
In-Reply-To: <14782@nixpkgs.nixlore.dev>
References: <14782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14782#issuecomment-211233175
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would solve this by e35a5fc. Any comments? It seems to work well &ndash; I checked outputs of xz, gettext and mpfr so far.

Note that after merging closure-size, this problem happens whenever you define `outputs`, even without splitting docs, except if you define `setOutputFlags = false;`.
