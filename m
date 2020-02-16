From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sun, 16 Feb 2020 10:17:12 +0000
Message-ID: <80262.r359393084@nixpkgs.nixlore.dev>
In-Reply-To: <80262@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#pullrequestreview-359393084
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @zimbatm I found an issue with the pre-existing validation logic: it ran prior to the patch phase, so if the patch phase were going to fix a deficient cargo.lock it would've checked too early.

This isn't causing any build failures, but prevents us from upgrading the ~20 packages that need it to the newer infra.  I've done 3 packages in staging here to demonstrate this works.
