From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Thu, 27 Feb 2020 15:04:03 +0000
Message-ID: <81033.c592010719@nixpkgs.nixlore.dev>
In-Reply-To: <81033@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#issuecomment-592010719
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks fine to me.

Usually I’m all for deduplication, but for these old version the main use case is being able to delete them very easily in the future, without creating dead code paths (or complications) in the current version. So yeah, whenever we update a major version let’s just copy the old one to a subdirectory, reference it from outside and be done with it.
