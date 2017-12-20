From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-info: apply SC1117 suggested fix
Date: Wed, 20 Dec 2017 00:41:07 +0000
Message-ID: <32857.c352930369@nixpkgs.nixlore.dev>
In-Reply-To: <32857@nixpkgs.nixlore.dev>
References: <32857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32857#issuecomment-352930369
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://howoldis.herokuapp.com/ gives an explanation:

> For a channel to be updated two conditions need to be satisfied:
> - Particular jobset evaluation needs to be completely built ie. no more queued jobs, even if some jobs may fail
> - Particular jobset evaluation's tested/unstable job needs to be built succesfully

And the evaluation of that nixos-unstable jobset has not completed yet: https://hydra.nixos.org/eval/1419641#tabs-unfinished . My understanding is that the channel will update after no jobs remain in the queue, even if they will be cancelled.
