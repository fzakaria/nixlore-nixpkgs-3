From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: add zeek module and fix zeekctl to deploy it.
Date: Sat, 02 May 2020 12:46:11 +0000
Message-ID: <86494.c622948268@nixpkgs.nixlore.dev>
In-Reply-To: <86494@nixpkgs.nixlore.dev>
References: <86494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86494#issuecomment-622948268
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GTrunSec I appreciate you put in so much work into that. I hope to be able to free up some time to help debug this during the next couple of days.

I suspect the error you get is a result of zeekctl trying to create a folder in the `PREFIX` where zeek is installed, which in case of nixos is in the store, which is mounted read-only by default.
