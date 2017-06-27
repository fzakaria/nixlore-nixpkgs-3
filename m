From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question: How to specify fileSystems.X where X = an element of a list
Date: Tue, 27 Jun 2017 15:36:35 +0000
Message-ID: <17088.c311397160@nixpkgs.nixlore.dev>
In-Reply-To: <17088@nixpkgs.nixlore.dev>
References: <17088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17088#issuecomment-311397160
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be possible to do it like this:
```
{pkgs, config, ...}:
let generatedFSs =...;
in {
  various configurations ...;
  imports = [ ... generatedFSs ... ];
}
```
The `imports` clause performs deep merge of NixOS attrsets. Also, there exists `recursiveUpdate` in `lib/attrsets.nix`, which performs similar job.
