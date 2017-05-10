From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically linking readline fails
Date: Wed, 10 May 2017 11:26:09 +0000
Message-ID: <25267.c300453447@nixpkgs.nixlore.dev>
In-Reply-To: <25267@nixpkgs.nixlore.dev>
References: <25267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25267#issuecomment-300453447
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the order matters as @cleverca22 mentions, but you also need to link against the entire static dependency closure of the application you're compiling. Dependencies can be resolved automatically for dynamic libraries, because they include references to the libraries that they in turn require, while static libraries do not.
