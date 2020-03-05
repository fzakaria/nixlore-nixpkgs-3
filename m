From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: Move target libraries to `lib` output when building a cross compiler
Date: Thu, 05 Mar 2020 20:05:37 +0000
Message-ID: <81781.c595421923@nixpkgs.nixlore.dev>
In-Reply-To: <81781@nixpkgs.nixlore.dev>
References: <81781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81781#issuecomment-595421923
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The functional difference is that the libraries are placed in `$lib/$targetConfig/lib` (which is the directory convention using by the GCC build scripts) rather than `$lib/lib`. This requires a minor change to cc-wrapper. Subjectively, I believe it is cleaner because it unifies the handling of the cross and non-cross cases and is therefore easier to reason about.
