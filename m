From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Complete build on "wide" public cloud?
Date: Wed, 18 Oct 2017 09:53:16 +0000
Message-ID: <30525.c337531625@nixpkgs.nixlore.dev>
In-Reply-To: <30525@nixpkgs.nixlore.dev>
References: <30525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30525#issuecomment-337531625
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're really talking about thousands of machines, then Hydra is not really appropriate due to its centralized architecture. This would require a different architecture to be scalable. E.g. each worker node independently fetches work items from a queue, where a work item is something like "build the `foo` attribute from repo `git://bar`", and independently uploads the results to S3.
