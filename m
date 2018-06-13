From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Wed, 13 Jun 2018 16:25:07 +0000
Message-ID: <41915.c397000698@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-397000698
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't libxml2 install the .a files on its own?

It does, now there is `lib/libxml2.a` in the default and the static outputs. The proper fix is to use `moveToOutput` in the `postFixup` phase and delete `postInstall`, but I'm not sure if it should be fixed or just reverted because it does not seem useful in Nixpkgs. @nlewo, could you provide motivation for this change?
