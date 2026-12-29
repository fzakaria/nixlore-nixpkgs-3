From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.opentelemetry-*: 1.43.0/0.64b0 -> 1.45.2/0.66b2
Date: Tue, 29 Dec 2026 17:37:49 +0000
Message-ID: <585167.c8194241585@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167#issuecomment-8194241585
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229173749.ep4zVAMyN4exFAuco_xDJf3Raiz7aR7pc67dY7CSoWM@z>

Converting this to draft as a number of dependencies have changed, and there is an optional-dependencies group now that contains the library being instrumented. The correct thing to do here is to separate it and check if any reverse dependencies depend on the individual packages only or with the `[instruments]`, extra, which should be reflected in the corresponding nix packages.
