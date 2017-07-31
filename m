From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik documentation for setting up the database don't work for any mysql packages in nixpkgs.
Date: Mon, 31 Jul 2017 07:41:36 +0000
Message-ID: <27703.c318992817@nixpkgs.nixlore.dev>
In-Reply-To: <27703@nixpkgs.nixlore.dev>
References: <27703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27703#issuecomment-318992817
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, the plugins are named auth_socket and unix_socket, making things incompatible, great. 😆

I'd appreciate a PR updating the docs accordingly, please link it here so I can cross-check it. 👍

You know about the problem that `initialScripts` are only executed on the very first database start, and never after? Or isn't that a problem with NixOPs? While I use `initialScripts` myself as a memory aid and for recreating the machine, I'd probably not mention it in the docs to avoid confusion for users who already have a database up and running and *then* want to install piwik, which is probably the majority.
