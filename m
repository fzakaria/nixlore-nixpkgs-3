From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Mon, 16 Oct 2017 11:57:39 +0000
Message-ID: <30088.c336864930@nixpkgs.nixlore.dev>
In-Reply-To: <30088@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#issuecomment-336864930
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I suspect the build failures with parallel builds must be more likely to exist when the build machine is heavily loaded, like e.g. if a 4-core machine is building 4 different packages at the same time, possibly with most of them having parallel builds enabled as well.

I say this because that's what I usually do on my build machine and whenever I try enabling parallel builds in rustc, it fails with high probability, while other people who have tried manually building rustc by itself almost never experience these build failures.

This may also be why they don't experience this problem upstream, perhaps their continuous integration system maintains a low load average and therefore doesn't run into these kind of more extreme race conditions?
