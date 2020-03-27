From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Fri, 27 Mar 2020 19:33:10 +0000
Message-ID: <78648.c605275242@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-605275242
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, #41858 (or home-manager) seems like a better fit. The issue with `/etc/skel` is that it's the sort of standard that we *don't* really want to follow in NixOS because it's not very declarative (e.g. if users modify it outside of their NixOS configuration). Having said that, any option specifying the initial contents of a stateful entity is inherently a non-congruent form of configuration management, so it doesn't really matter that much...
