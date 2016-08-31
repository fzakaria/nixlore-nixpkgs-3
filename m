From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Fix_issue_#17914_:_Add_python_bindings_to_neuro?= =?utf-8?q?n_derivation_and_minor=E2=80=A6?=
Date: Wed, 31 Aug 2016 08:41:11 +0000
Message-ID: <17937.c243697817@nixpkgs.nixlore.dev>
In-Reply-To: <17937@nixpkgs.nixlore.dev>
References: <17937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17937#issuecomment-243697817
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem still exist on trunk.

It comes from the fact openmpi ship the libtool .la files when it should not

consequently, libtool in neuron try to add the indirect dependency (libibverbs) when it links with openmpi when this one is not part of its propagated dependency.

libibverbs should not be part of the propagated dependency.
Get rids of the *.la files shipped by openmpi should solve the issue.

 Libtool *.la files are harmful to package managers as a general rule
