From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Tue, 19 Jun 2018 00:15:20 +0000
Message-ID: <39986.c398234511@nixpkgs.nixlore.dev>
In-Reply-To: <39986@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#issuecomment-398234511
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's because the Darwin bootstrapping recently was changed referred to `llvmPackages_5` directly. Unfortunately this hard-coding of version was necessary because we need to override `llvmPackages` too, and don't want to break `llvmPackages == llvmPackages_5`.

I've fixed this and rebased the PR.
