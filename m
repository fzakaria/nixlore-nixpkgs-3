From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell:_make_generic_builder_follow_compiler?= =?utf-8?q?=E2=80=99s_shared_config?=
Date: Fri, 22 Jun 2018 15:10:51 +0000
Message-ID: <42311.c399475606@nixpkgs.nixlore.dev>
In-Reply-To: <42311@nixpkgs.nixlore.dev>
References: <42311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42311#issuecomment-399475606
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we can revert this in the interim, but let me continue to argue for this approach.

@peti so first of all, are you OK with us adding the cross exceptions to the generic builder default? If we do, then the default becomes a verbose condition that doesn't to me express a policy other than "build shared libraries where possible". (Any other interpretation would strike me as an "overfit" one.) If we don't, then users must manually instruct generic-builder even when they don't actually care and just want working builds.

And even in the leave-as-is case, I still read the default that way. It makes no sense that below a certain version most people just don't want shared libraries. It makes far more sense that most people always want shared libraries, but also have static libraries than none at all. This PR exactly formalizies that second generalization of people's desires with the new default.
