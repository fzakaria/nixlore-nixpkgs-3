From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Sun, 23 Nov 2025 15:20:46 +0000
Message-ID: <456491.c3568072740@nixpkgs.nixlore.dev>
In-Reply-To: <456491@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#issuecomment-3568072740
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251123152046.hemAxAQU8zpzbcNk6RZdgYVT8r9ZnH9oTRs2yFwKeZs@z>

Ok, I've rebased this PR now and also added a commit that updates authentik to the latest version that fixes two CVEs.

I much prefer just having one module, but I did incorporate your feedback: The outposts no longer share secrets/environment vars with the worker/server and that the module uses systemd's credential system. They also no longer use the same user, but systemd's dynamicUser
