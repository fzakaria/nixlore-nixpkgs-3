From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Mon, 15 Dec 2014 07:19:37 +0000
Message-ID: <5246.c66957409@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-66957409
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About systemd services, those should be more automatized starting from the sal services. Otherwise it becomes annoying to write services.

While we talk about annoyance...

I guess we need to consider templatability of both SAL part and SystemD
include-sal even more than their brevity.

Writing services from scratch is already more annoying (relative to just
writing a start-script and stop-script with Nix ${}) than writing
packages (relative to a build script). For packages I still prefer to 
start from a ten-line template and fill in the blanks. Maybe we should 
have an official fill-in-the-blanks template for service?
