From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Mon, 21 Dec 2026 19:28:16 +0000
Message-ID: <603906.c7923923433@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#issuecomment-7923923433
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221192816.POpovyU6tUPYO_7PwpZN1uPgBTlngM_gXdWPVev8o78@z>

That stack trace looks very similar to https://github.com/dotnet/runtime/issues/134044. We're using libunwind 1.8.3, which predates https://github.com/libunwind/libunwind/pull/993. The bundled copy already has a workaound for this race: https://github.com/dotnet/runtime/pull/97817

Does it still crash with `DOTNET_TC_OnStackReplacement=0`?
