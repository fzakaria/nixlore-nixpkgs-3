From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME cert renewal overwrites ownership for other certs, breaking services
Date: Wed, 10 May 2017 13:34:11 +0000
Message-ID: <25182.c300483249@nixpkgs.nixlore.dev>
In-Reply-To: <25182@nixpkgs.nixlore.dev>
References: <25182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25182#issuecomment-300483249
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see.  The race condition is added in the PR when the directory is chown'd to the appropriate group.  So it sounds like my try_files fix to give each certificate its own challenge directory would actually fix this.
