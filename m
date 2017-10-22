From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libreswan: add missing runtime dependencies
Date: Sun, 22 Oct 2017 16:24:39 +0000
Message-ID: <30678.c338490006@nixpkgs.nixlore.dev>
In-Reply-To: <30678@nixpkgs.nixlore.dev>
References: <30678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30678#issuecomment-338490006
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just needed the module, and in the logs it complained. I basically added everything that was missing so that the service successfully starts. One thing I haven't added is the loading of the `af_key` kernel module, apparently required for `netkey`. It should have been autoloaded, but there's no note in the logs.
