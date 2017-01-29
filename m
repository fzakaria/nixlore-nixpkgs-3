From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Sun, 29 Jan 2017 11:54:25 +0000
Message-ID: <16654.c275909116@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275909116
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've addressed most concerns. I cannot resurrect the `setuidPrograms` method (tried to but didn't realize it wasn't going to work anyway) because that depends on dynamically generating the wrappers at activation time and having access to the system's path, instead of generating statically within via a derivation, so we need to explicitly specify the program's path. There is a strong security argument for doing this, I think, and the new API using attrsets and sane defaults keeps it pretty lightweight still.

Sorry for the messy commit history, I wasn't expecting to churn this much on this PR.
