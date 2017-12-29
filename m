From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: rewrite on top of GLib
Date: Fri, 29 Dec 2017 18:31:05 +0000
Message-ID: <33139.c354483069@nixpkgs.nixlore.dev>
In-Reply-To: <33139@nixpkgs.nixlore.dev>
References: <33139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33139#issuecomment-354483069
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think C++ is a bad language because it's very complex.

`g_autofree` is negligible convenience, and improvement mostly comes from utility functions: `g_build_filename`, `g_mkdtemp_full` (handles `chmod`), `g_file_test`, `g_dir_open` (doesn't return `.` and `..` unlike `opendir`), `g_strv_contains`.
