From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-steam-integration: Append "Settings" to launcher menu item
Date: Thu, 18 Jan 2018 23:49:53 +0000
Message-ID: <34020.r89974025@nixpkgs.nixlore.dev>
In-Reply-To: <34020@nixpkgs.nixlore.dev>
References: <34020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34020#pullrequestreview-89974025
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`postInstall` doesn't run since this defines a custom `installPhase` (and as a result, this change does nothing).

Probably simplest to just append this to the existing `installPhase`.  Alternatively there's some magic hook invocation that "should" be executed at the beginning of custom installPhase definitions to run these things.
