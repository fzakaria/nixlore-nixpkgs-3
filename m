From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Tue, 19 Sep 2017 14:19:21 +0000
Message-ID: <29541.c330554923@nixpkgs.nixlore.dev>
In-Reply-To: <29541@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#issuecomment-330554923
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the default version was 4 before, it probably makes sense to change it to 5. Not really any backwards-incompatible things happened, except with internal C++ API stuff.

I think you're saying changing the default for users of clang/libc++ is likely not problematic? If so then I agree with your reasoning.

Users of the C++ API however are likely to break, although AFAIK the changes there are somewhat minor conceptually but still require attention.

IIRC the same version is used for both of these use cases so changing it impacts both types of users, although of course this could be routed around should that be useful.
