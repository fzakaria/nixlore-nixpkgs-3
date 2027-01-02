From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: inherit lib functions into global scope
Date: Sat, 02 Jan 2027 02:11:51 +0000
Message-ID: <519141.rc5120126048@nixpkgs.nixlore.dev>
In-Reply-To: <519141.patch.876bb03dfd95@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev> <519141.patch.876bb03dfd95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#discussion_r5120126048
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102021151.sceAg98xZC9nseOcGUxZGBTwrxcqG8UT33OmRpMwskE@z>

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix

My knowledge of eval quirks is a bit rusty, but am I correct in understanding that you don't inherit these because they're only called once per "import" of `buildEnv`, and not on every call, as the other ones are?
