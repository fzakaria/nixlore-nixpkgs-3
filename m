From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: "meta" packages for util-linux, procps, and nettools
Date: Tue, 03 Apr 2018 18:10:07 +0000
Message-ID: <25188.c378344554@nixpkgs.nixlore.dev>
In-Reply-To: <25188@nixpkgs.nixlore.dev>
References: <25188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25188#issuecomment-378344554
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```getconf```, ```iconv```, and ```locale``` are in the POSIX standard so we should be able to have unix tools for them :

- http://pubs.opengroup.org/onlinepubs/9699919799/utilities/getconf.html
- http://pubs.opengroup.org/onlinepubs/9699919799/utilities/iconv.html
- http://pubs.opengroup.org/onlinepubs/9699919799/utilities/locale.html

```getent``` is not however.

```glibc``` should be in the stdenv right? It would be good to put these in the macOS stdenv as well though for consistency (or more controversially, remove it from the Linux stdenv). If we can get away with explicitly listing them, they can probably go in unix-tools.nix.

Although if possible, I'd prefer if we listed them out individually in the build inputs. The "buildEnv" stuff is more just for compatiblity.
