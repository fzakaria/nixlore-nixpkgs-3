From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Wed, 19 Jul 2017 13:44:28 +0000
Message-ID: <27394.c316392036@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-316392036
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I started thinking about a comment-parsing implementation for the hnix parser of the nix language a few days back.

If comments can be introspected they become part of the code and need to be tested like the rest of the code. It's probably better to keep comments free-form and add a notion of introspectable object annotation to the language. That way comments are reserved to the developer to better understand the code and it's possible to extend the language with more information. Nix values are already a big union struct so more data could be bolted-on.
