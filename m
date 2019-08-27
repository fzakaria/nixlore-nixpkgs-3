From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Tue, 27 Aug 2019 00:32:14 +0000
Message-ID: <65283.c525085567@nixpkgs.nixlore.dev>
In-Reply-To: <65283@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#issuecomment-525085567
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, this is my understanding of how it works:
- X2go is a very old remote desktop/single app program that uses (only) SSH for transport (including file/printer sharing, sound, etc.) built on nx-libs.
- Each new session starts a proxy X-server which supports some clever local caching of images, mouse movements, compression etc. so the performance is much better than VNC or pure X-Forwarding.
- The x2go user in this PR is pretty much irrelevant for everything and can be ignored, it only owns a session DB and runs a cleanup job there.
- Session start up, listing of running sessions, suspension, etc is handled with binaries (random Perl and bash scripts), started directly by the user.

The client (there is more than one) uses plain SSH commands to start and control sessions with a *client-side hardcoded PATH* (see for example [here](https://code.x2go.org/gitweb?p=x2goclient.git;a=blob;f=src/sshprocess.cpp;h=70c3b1ce53322730f50c191e22bdf19e2dbe81a0;hb=HEAD#l204)).
So the client literally does something like `ssh <host> bash -c '...;export PATH="/usr/local/bin";...;x2go(*, e.g. start|resume|closesession|...) [args]'`
Since this comes from the client, even if we patch the client in NixOS now, no other or old clients would be able to connect, it's kinda part of the "protocol", so we symlink the assumed binaries to one of the PATHs.

We could possibly add a new client-patch to add `/run/current-system/sw/bin` or so, and hide these links behind a `enableNonPatchedClientPath` switch or something like that, but I think it would always just be that + normal enable in practice anyway.
