From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: add package set for graalpython 3.7
Date: Sun, 20 Oct 2019 14:01:41 +0000
Message-ID: <71441.c544255130@nixpkgs.nixlore.dev>
In-Reply-To: <71441@nixpkgs.nixlore.dev>
References: <71441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71441#issuecomment-544255130
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setuptools can't actually build yet. Maybe https://github.com/NixOS/nixpkgs/pull/71438 helps? According to upstream graalpython likely won't work with packages but let's see.

To do:
- [ ] setup hook for `$PYTHONPATH`. Don't want to add it to the interpreter because that would cause a rebuild. Hmm...
- [ ] sitecustomize.py needs to be copied in. That means we need to do a build anyway.
