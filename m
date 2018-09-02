From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 19:23:21 +0000
Message-ID: <45670.c417953895@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-417953895
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I don't have time to do a very thorough review right now unfortunately, and I would appreciate it if someone who actively uses k8s on NixOS right now would chime in -- I no longer do.

I will add a few notes (and some that @johanot and I have already talked about, for visibility.)

- I'm very happy about the documentation, especially coupled with the improvements to the `roles` setup, which now seems robust and secure. Thanks for this!

- I'm very happy that `roles` now works better than ever before!

- I wish we could reduce the number of options. I think it's OK to accept this right now, especially with a push for 18.09, but it should be a priority to try and reduce the number and simplify the module in general in the future (we've already talked about this.)

- I wish we could rely on mechanisms internal to k8s for bootstrapping. Maybe in the future...

- I would like some in-code comments about how mkCert works, if possible. :)

I'll do a quick line-by-line driveby as well.
