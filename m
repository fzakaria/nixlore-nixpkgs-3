From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Fri, 18 Jan 2019 11:49:25 +0000
Message-ID: <54150.c455520829@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-455520829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if there's much point in supporting more than one setting file per db?

Actually each database corresponds to a single binary file. (And possibly multiple source keyfiles in `<db>.d` directory but they are irrelevant for us.) Did you mean to write about profiles?

Hmm, using `file-db` pointing to a generated DB in Nix store might even be cleaner than using `system-db` and generating the file somewhere in `/etc`.
