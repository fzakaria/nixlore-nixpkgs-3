From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Implement RFC0035 II: Electric Boogaloo
Date: Mon, 05 Nov 2018 15:59:07 +0000
Message-ID: <49769.c435928220@nixpkgs.nixlore.dev>
In-Reply-To: <49769@nixpkgs.nixlore.dev>
References: <49769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49769#issuecomment-435928220
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Synthetica9 If I understand correctly, this allows the scheme name = "ocaml${ocaml.version}-${pname}-${version}" or name = "coq${coq.version}-${pname}-${version}", etc. Correct?

Correct. The current check is whether both `pname` and `version` (if the attributes exist) appear in `name` in their entirety. So any prefix, postfix, whatever is allowed. This was the most forgiving check I could think of that still meant anything, and it found a few genuine problems (see: most of the commits in this PR).
