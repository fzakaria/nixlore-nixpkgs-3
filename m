From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Netsurf: init at 3.5
Date: Wed, 22 Jun 2016 14:31:33 +0000
Message-ID: <16347.c227762710@nixpkgs.nixlore.dev>
In-Reply-To: <16347@nixpkgs.nixlore.dev>
References: <16347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16347#issuecomment-227762710
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just two tiny annotations:
- The imports of pkgconfig and which seem unused in most of the packages.
- You always overwrite `buildPhase` and `installPhase` with identical environment variables. Maybe set `buildFlags` instead and remove the explicit phases.
