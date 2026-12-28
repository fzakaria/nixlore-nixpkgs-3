From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karabiner-elements: 15.7.0 -> 16.3.0, karabiner-dk: 6.6.0 -> 8.6.0
Date: Mon, 28 Dec 2026 17:37:50 +0000
Message-ID: <575998.c8158800612@nixpkgs.nixlore.dev>
In-Reply-To: <575998@nixpkgs.nixlore.dev>
References: <575998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575998#issuecomment-8158800612
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR would now also fix a build failure on master. With #604380, kanata.passthru.darwinDriverVersion is 8.0.0, but karabiner-dk still fetches the 6.6.0 source, which has no 8.0.0 installer. 

Fetching v8.0.0 source locally makes kanata.darwinDriver build for me. 

If the karabiner-elements 16 update needs more testing, could the karabiner-dk bump be split out and merged first to resolve the kanata mismatch?
