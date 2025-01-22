From: "iyzsong" <iyzsong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General problems with environment variable wrappers
Date: Wed, 22 Jan 2025 13:09:13 +0000
Message-ID: <60260.c2607208486@nixpkgs.nixlore.dev>
In-Reply-To: <60260@nixpkgs.nixlore.dev>
References: <60260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60260#issuecomment-2607208486
X-GitHub-Login: iyzsong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm try to address this issue (for Guix) via search path values files.

The idea is to patch softwares/libraries not only get search path values from environment (via `getenv`), but get via files,
get from environment is still needed for profiles.
A wrapper made in this way won't use scripts to export env, but will create search path values files for each output (eg: as `$out/etc/search-paths.d/QT_PLUGIN_PATH`, `$out/etc/search-paths.d/XDG_DATA_DIRS`, etc). 
When a executable is running, it will use a environment variable (for non-ELF scripts, set by interpreters, need patch python, etc.) or `/proc/self/exe` (for ELF executables) to find its location in store, and then read those search path files from there.

In this way search paths from wrappers won't leak into the environment.

Guix thread for reference: https://issues.guix.gnu.org/75688

How's this sounds?  Thanks.
