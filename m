From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sun, 02 Jun 2019 08:15:58 +0000
Message-ID: <62314.c498009734@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-498009734
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked, it seems that originally, `CC=gcc` and both `gcc` and `cc` both point into the `gnatboot` package. We'll need to figure out some way to have `gnatboot` override `stdenv`. I'm not sure if the `stdenv` C compiler is still needed, but some C will need to be compiled.
