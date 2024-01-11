From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide builder or tool for Electron
Date: Thu, 11 Jan 2024 09:31:44 +0000
Message-ID: <46382.c1886712954@nixpkgs.nixlore.dev>
In-Reply-To: <46382@nixpkgs.nixlore.dev>
References: <46382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46382#issuecomment-1886712954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be good to just plop a link to whatever replaced atomEnv, so people aren't stranded here

You shouldn't be using atomEnv or any replacement at all but the compiled/bin electron from nixpkgs. The only exception I know to this is vscode which uses a fork.

> @SuperSandro2000 just for the record, `buildNpmPackage` is the solution?

or mkYarnPackage or anything similar.

> From what I can tell, the only Electron apps available in nixpkgs are Atom and nyalas-mail-bin, and both have very long custom build commands.

This no longer helds true. Almost all electron apps we have have pretty short and standard phases.
