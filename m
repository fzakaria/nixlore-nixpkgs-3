From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: expose pepperFlash version option
Date: Wed, 09 Oct 2019 22:54:49 +0000
Message-ID: <68148.c540240699@nixpkgs.nixlore.dev>
In-Reply-To: <68148@nixpkgs.nixlore.dev>
References: <68148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68148#issuecomment-540240699
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas I don't have a use-case for anything but latest Flash (although, heaven's defend them, someone might e.g. for development). But Adobe releases new versions (and yanks the immediately previous one) on their own schedule, which means that until there is an override somewhere, nixpkgs will be able to install Flash only some of the time.

As to joining them into a single derivation - how would that work? The two plugins come from different sources and have different hashes.

Moving the ppapi one to a simple top-level derivation, however, makes complete sense to me. Should we do that?
