From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add test for ACME
Date: Thu, 27 Jul 2017 18:44:50 +0000
Message-ID: <27683.c318451591@nixpkgs.nixlore.dev>
In-Reply-To: <27683@nixpkgs.nixlore.dev>
References: <27683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27683#issuecomment-318451591
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar: Probably a good idea, although I think we should factor the components out one by one. My original intent was also to make it a generic service, but it has a shitton of configuration options that we need to take care of. If we split it up into packages now, we'd also need tests for the boulder service itself, because then package bumps can break the service as well.

What this does at the moment is taking the test configs and patching them, so that they closely resemble what they run in production (although we'd still need to switch to unbound, because that's what they're running).
