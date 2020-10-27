From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Tue, 27 Oct 2020 14:06:28 +0000
Message-ID: <24844.c717268010@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-717268010
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working with a small loader without support for RPATH so I've tried [patching](https://github.com/ehmry/llvm-project/commit/3258a25c68d35d12c39f803fdc523251eb0feeb7) Clang to resolve libraries to absolute paths before linking, but LLD somehow unresolves them to filenames. Even if it did work, patching during fixupPhase is still probably the most robust solution because there tools can distinguish between temporary paths and permanent store paths.

EDIT: This behavior is stupid easy to patch in LLVM LLD: https://github.com/ehmry/llvm-project/commit/796dbd9259ddc43a82c0551b78fb81d06bbcb6bc
