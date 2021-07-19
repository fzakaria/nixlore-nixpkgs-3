From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub is not reproducible when export-subst is used
Date: Mon, 19 Jul 2021 20:54:39 +0000
Message-ID: <84312.c882852266@nixpkgs.nixlore.dev>
In-Reply-To: <84312@nixpkgs.nixlore.dev>
References: <84312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84312#issuecomment-882852266
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered an instance of this from using `%h`, where github would randomly serve one of two versions of an archive containing slightly different short hash lengths (presumably because the servers generating the archives somehow had different defaults or git versions or something?)

Even ignoring that github discrepancy, `%h` seems just as unreliable because the prefix hash length might change over time as the repo history grows.
