From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Thu, 09 Oct 2014 04:25:48 +0000
Message-ID: <3661.c58461893@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-58461893
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I didn't have time to fully fix the issues I listed above but still think those 3 should get the committed version working. I've also discovered a marvelous way to get the command-line tools with no credentials, directly from Apple. `fetchadc` is still useful for xcode and other developer downloads, but the bootstrap shouldn't need credentials after I implement it. I basically just need to do what the software update service does, since they support getting the command-line tools automatically for you through the update service.
