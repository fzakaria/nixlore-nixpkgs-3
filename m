From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC cannot print its configuration options
Date: Sun, 02 Oct 2016 23:36:23 +0000
Message-ID: <19151.c251004071@nixpkgs.nixlore.dev>
In-Reply-To: <19151@nixpkgs.nixlore.dev>
References: <19151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19151#issuecomment-251004071
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think mangling the hashes would just require one line that calls `sed` inside of the top-level `configure` file and modifies the variable `TOPLEVEL_CONFIGURE_ARGUMENTS`,

Does anyone know in particular what build-time dependencies GCC has which are listed in the configuration arguments and are not run-time dependencies?  If those dependencies are small then maybe we should just have the full configure flags be printed and not try to mangle anything.
