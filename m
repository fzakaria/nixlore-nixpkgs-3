From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Wed, 22 Jul 2020 09:25:07 +0000
Message-ID: <83479.c662346436@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-662346436
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I started reviewing this, and as noted before things seem mostly straightforward :)

However, I wondered one thing: Is setup for non-local access really a use case we want to support in this module? etesync-dav is intended to be run as a local proxy, so that the dav client becomes the actual cryptographic endpoint, to make things "end to end".
There are a bunch of options in this module (`openFirewall`, `sslCertificate`, `sslCertificateKey`, `host`) that don't fit this idea. Do either of you use etesync-dav in this way, personally?

As a concrete proposal for discussion: We could drop those options listed above in favor of a generic `settings` one, which is passed straight into the environment. That gives flexibility to folks with any use case, but also avoids having more than half the options of this module in the "not really the intended way of using it" bucket.

For comparison, I pushed the etesync-dav module I use in home-manager for the same purpose: https://github.com/rycee/home-manager/pull/1398
