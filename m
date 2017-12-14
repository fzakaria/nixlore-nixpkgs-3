From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] neomutt: 2017-12-08 -> 2017-12-15
Date: Thu, 14 Dec 2017 19:37:46 +0000
Message-ID: <32546.c351813993@nixpkgs.nixlore.dev>
In-Reply-To: <32546@nixpkgs.nixlore.dev>
References: <32546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32546#issuecomment-351813993
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added now nullmailer as optional dependency and tested it. autosetup finds the sendmail binary, when i set  `withSentmail` to true by default. That means, `"ac_cv_path_SENDMAIL=sendmail"` (from https://github.com/NixOS/nixpkgs/commit/8d46191ddc99981f311cbcafbdda0ea047fb021b) is not necessary anymore.

Additionally, i have now added lua as an optional dependency and tested if it occurs in `neomutt -v`

I think this PR can be merged now.
