From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aespipe: 2.4e -> 2.4f
Date: Tue, 08 Oct 2019 15:41:45 +0000
Message-ID: <70547.c539574701@nixpkgs.nixlore.dev>
In-Reply-To: <70547@nixpkgs.nixlore.dev>
References: <70547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70547#issuecomment-539574701
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary is lacking Padlock and AES-NI specific instructions at the moment.
I'll add a configure flag soon to enable these by default.

From upstream README:

> --enable-padlock and
> --enable-intelaes options can be used in situations where build host
> computer doesn't have padlock/intelaes hardware, but intended target
> computer does. padlock/intelaes code always include run time fall back to
> slower software implementation in case the padlock/intelaes hardware isn't
> found.
