From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh.listenAddresses cause an infinite recursion
Date: Mon, 13 Apr 2015 20:39:31 +0000
Message-ID: <7354.c92491693@nixpkgs.nixlore.dev>
In-Reply-To: <7354@nixpkgs.nixlore.dev>
References: <7354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7354#issuecomment-92491693
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robberer, This is sadly an expected behaviour which is that `_module.check` (or its old alias) should not be defined with any other option definitions, but only with an unconditional value.
