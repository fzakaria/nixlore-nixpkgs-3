From: "ricilake" <ricilake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 61: flex-2.6.4: 1 advisory
Date: Mon, 31 Aug 2020 13:53:29 +0000
Message-ID: <55386.c683792976@nixpkgs.nixlore.dev>
In-Reply-To: <55386@nixpkgs.nixlore.dev>
References: <55386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55386#issuecomment-683792976
X-GitHub-Login: ricilake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this bug does not cause stack overflows in the generated code. The function and file referred to in the bug (mark_beginning_as_normal in nfa.c) are part of the flex code generator, not part of the generated code. If flex crashes before generating any code, that can hardly be a vulnerability. If flex does not crash, the generated code is fine (or perhaps subject to other unreported bugs, who knows, but the NFA has been generated correctly).

This and a couple of similar bug reports regarding Bison have been incorrectly classified as vulnerabilities precisely because of a confusion on the part of the reporter / investigator between code generation and generated code. (I note that Internal Compiler Errors -- ICEs -- in Clang and GCC are not reported as vulnerabilities, even ICEs which lead to crashes, presumably because there is a clearer understanding in the context of a compiler than a niche code generation tool.)
