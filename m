From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-disk-image: add compressed option to compress qcow2 images
Date: Sun, 12 Nov 2017 12:24:16 +0000
Message-ID: <31535.c343733480@nixpkgs.nixlore.dev>
In-Reply-To: <31535@nixpkgs.nixlore.dev>
References: <31535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31535#issuecomment-343733480
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I've noticed that which is why I've deleted the comment. Didn't know about storing writes separately, interesting, makes sense to deduplicate this given instances are meant to be ephemeral and usually don't get heavy updates.

> I'm not going to test if compressed images are supported by Amazon or other cloud providers.

At least Amazon doesn't support qcow2 at all: their import tool supports raw and vpc, though.
