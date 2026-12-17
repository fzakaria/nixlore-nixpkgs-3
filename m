From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap go from source
Date: Thu, 17 Dec 2026 02:11:05 +0000
Message-ID: <277244.c7792524657@nixpkgs.nixlore.dev>
In-Reply-To: <277244@nixpkgs.nixlore.dev>
References: <277244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277244#issuecomment-7792524657
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217021105.ZxfKQ_V0zSrXC1kUK7Wnj87eyX_X_sm6JDnGJhr1mJU@z>

Hi those interested in this issue! I've been looking into the feasibility of doing this recently, and have been seeing some quite positive signs. I'm now at the stage where I have some preliminary work, which I'm looking for feedback on from those using less common OSes and architectures.

This is the branch: https://github.com/GraysonTinker/nixpkgs/tree/go-source-bootstrap. Currently it's in a state where I can get a ca-hash-identical toolchain on both x86_64 and aarch64 Linux, and with quite little added maintenance burden.

I would greatly appreciate testers who are willing to spend some time compiling at least to the first bootstrap on NixBSD and exotic Linux architectures. I'm not clear based on any obvious documentation whether gccgo adequately supports FreeBSD, so reports will be very useful there to know if it still needs the binary bootstrap. All the same Linux architectures *should* be supported, but verification is always good. Reports if the CA hash differs are also helpful.

Darwin isn't supported (edit: actually, broken on this branch, will be fixed later) and has essentially no feasible path to bootstrap left, so I think it's unlikely it will ever happen. Also, cross-compilation of the toolchain itself is currently broken for reasons unrelated to source-bootstrapping. After the issue is resolved upstream I believe it should work without issue.

(Note, just for the record: this is not a guarantee that this work will ever land, or that it will remain in-tree long-term. For now it's just an experiment :)
