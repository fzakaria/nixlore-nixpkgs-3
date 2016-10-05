From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duply: No module named cryptography.hazmat.backends
Date: Wed, 05 Oct 2016 07:53:36 +0000
Message-ID: <18112.c251606765@nixpkgs.nixlore.dev>
In-Reply-To: <18112@nixpkgs.nixlore.dev>
References: <18112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18112#issuecomment-251606765
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am correct, `duply` calls `duplicity`, so the error we're seeing is in `duplicity`, and not in `duply` (therefore my fix in https://github.com/NixOS/nixpkgs/commit/400d1d5c89741c2d6e94aa5c60b13f03fdc53e1c didn't work). The `duplicity` package doesn't seem to have `cryptography`, only `pycrypto`, so I imagine that to be the problem.
