From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use mkEnableOption throughout Nixos where appropriate
Date: Fri, 16 Sep 2016 04:08:57 +0000
Message-ID: <18526.c247513780@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526#issuecomment-247513780
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should get rid of `mkEnableOption`.
1. I believe getting new people contributing is extremely important to NixOS. Nixpkgs, being without static types, is somewhat intimidating to read as a newcomer. You gain a foothold in this repo is recognizing patterns (such as seeing `mkOption` in a lot of places), grepping for things (such as to find examples of how `mkOption` is used), and building new things by following examples in the code (such as adding a new option by copying and modifying an existing `mkOption` call). More functions means less uniformity among the packages and a more difficult initial orientation process.
2. This is likely to encourage poor documentation. The default description, `Whether to enable ${name}`, is not sufficient for all boolean options. `mkEnableOption` rewards not including a more meaningful description, and it introduces friction into doing so later (since it requires changing to a different function).
