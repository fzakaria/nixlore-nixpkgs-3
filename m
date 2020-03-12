From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 61: uw-imap-2007f: 1 advisory
Date: Thu, 12 Mar 2020 05:20:34 +0000
Message-ID: <55393.c598011926@nixpkgs.nixlore.dev>
In-Reply-To: <55393@nixpkgs.nixlore.dev>
References: <55393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55393#issuecomment-598011926
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uw-imap upstream has vanished. FTP server is down, website is gone.

Two options here:
 - Drop uw-imap from Nix (which would remove IMAP functionality from php and hhvm, and break `prayer`, an IMAP web app.
 - Do what other distros are doing: keep their own copy of the source somewhere, and carry a custom patchset on top of it. The Fedora/CentOS patchset is probably a good one to mimic if we do this.

Anyone have an opinion on the best path forward?
