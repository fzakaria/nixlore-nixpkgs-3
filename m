From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Fri, 02 Feb 2018 09:38:08 +0000
Message-ID: <17106.c362535497@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#issuecomment-362535497
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting up an AFS server is much more complicated than just enabling a nixos module. You need a running Kerberos 5 server setup, to start with. You have to create a kerberos principal (i.e. account) with a special name ("afs/your-chosen-cell-name") and export that to the specific keytab ("/etc/openafs/server/rxkad.keytab").

This is really involved and way beyond the scope of the option description. It is documented in the Quick Start Guide, which, now, gets installed with the openafs package. But generally speaking, somebody who wants to setup an AFS server knows that this guide exists and is already following it while setting up the nixos service.

To make a long story short: What do you suggest on where to put the pointer to the documentation? I'd be happy to fix that.
