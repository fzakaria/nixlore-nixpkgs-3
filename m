From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Experiment] Separate security wrappers from NixOS
Date: Sat, 27 Apr 2019 07:15:12 +0000
Message-ID: <60289.c487262589@nixpkgs.nixlore.dev>
In-Reply-To: <60289@nixpkgs.nixlore.dev>
References: <60289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60289#issuecomment-487262589
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar local package in my system expression that uses the NixOS setuid wrapper source, takes a list of entries and produces a script to create/chown/chmod the wrappers. I do not default to `setuid` if nothing is specified.

… I also have exactly 4 setuid wrappers (FUSE2/FUSE3, `su` and `unix_chkpwd`), as most of the system requests are handled via a custom client-server protocol.
