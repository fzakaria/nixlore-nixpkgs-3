From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Tue, 10 Mar 2020 01:27:58 +0000
Message-ID: <80447.c596855593@nixpkgs.nixlore.dev>
In-Reply-To: <80447@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#issuecomment-596855593
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Leave it as it is. This has the downside that new matrix-synapse setups will probably have trouble upgrading since the database-creation will be done again since `/var/lib/matrix-synapse/db-created` doesn't exist.

Instead of checking the existence of that flag file, we could check the existence of the role and database directly and initialise those only if they don't, in some idempotent transaction executed in the preStart phase as @aanderse suggested.  This should be compatible with all the previous automatic initialisation methods used in this module in the past.
