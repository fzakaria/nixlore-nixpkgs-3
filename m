From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Usability: warn about nonexistent phases
Date: Sun, 03 Mar 2019 16:26:58 +0000
Message-ID: <56785.c469038646@nixpkgs.nixlore.dev>
In-Reply-To: <56785@nixpkgs.nixlore.dev>
References: <56785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56785#issuecomment-469038646
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean things should "consume" / mark their attributes as touched, and if something is left unused at the end, then complain?

Exactly. This could either be done via consuming (make it a function a la `{attr1, attr2): command`) or marking (make it an attrset of `{ command=; requires= }`).

> maybe this is what you meant by your env things

Yeah, any attributes that are only used to set environment variables would be put into the env attribute and be exempt from the check.
