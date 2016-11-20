From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc response fix
Date: Sun, 20 Nov 2016 00:50:28 +0000
Message-ID: <20561.c261750365@nixpkgs.nixlore.dev>
In-Reply-To: <20561@nixpkgs.nixlore.dev>
References: <20561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20561#issuecomment-261750365
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writing a response file would help with command length issues (cygwin, maybe others?), but you'd still be interpreting the incoming response file incorrectly unless you deal with $ etc.

gcc actually seems to do this when invoking ld.  If gcc is given any response files, it use a temporary response file with _all_ of the ld args, regardless of length.
