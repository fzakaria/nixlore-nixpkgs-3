From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: apply patch for CVE-2014-6271
Date: Wed, 24 Sep 2014 23:06:48 +0000
Message-ID: <4263.c56752727@nixpkgs.nixlore.dev>
In-Reply-To: <4263@nixpkgs.nixlore.dev>
References: <4263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4263#issuecomment-56752727
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't even know `bash` even _allows_ to pass functions to a subshell like this. But wouldn't this still be possible if you pass something like `env echo='() { printf "vulnerable?\n"; }' bash -c "echo not vulnerable?"` even after the fix?
