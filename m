From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: revert "remove types.optionSet", just deprecate
Date: Tue, 05 Mar 2019 00:10:36 +0000
Message-ID: <56857.c469479702@nixpkgs.nixlore.dev>
In-Reply-To: <56857@nixpkgs.nixlore.dev>
References: <56857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56857#issuecomment-469479702
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reverts https://github.com/NixOS/nixpkgs/pull/54637/commits/27982b408e465554b8831f492362bc87ed0ec02a

Related issues: https://github.com/NixOS/nixops/issues/1086, https://github.com/NixOS/nixops/issues/1107

@delroth there is zero cost keeping this code. The performance improvement was also quite small. The evaluation issues are more serious (I like to evaluate various parts of system and this "throw" breaks strict evaluations). Though I agree new NixOps should be released more often, but let's not push them before release
