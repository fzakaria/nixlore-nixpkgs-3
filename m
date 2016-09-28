From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: only enable the service if needed
Date: Wed, 28 Sep 2016 12:05:30 +0000
Message-ID: <19038.c250148012@nixpkgs.nixlore.dev>
In-Reply-To: <19038@nixpkgs.nixlore.dev>
References: <19038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19038#issuecomment-250148012
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using `audit=0`, that should make it impossible for journald to start the audit subsystem. Which means there is no need for the disableScript if the machine has already been booted with audit=0.

Maybe the alternative is in the disableScript to check for the kernel argument and just return 0 in that case?
