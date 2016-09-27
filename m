From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Output indices
Date: Tue, 27 Sep 2016 13:39:06 +0000
Message-ID: <18760.c249867399@nixpkgs.nixlore.dev>
In-Reply-To: <18760@nixpkgs.nixlore.dev>
References: <18760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18760#issuecomment-249867399
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the program that generates `programs.sqlite` fetches the NAR of every store path in the release from cache.nixos.org to enumerate the files inside it (see here <https://github.com/NixOS/nixos-channel-scripts/blob/master/generate-programs-index.cc#L191-L211>). This is kind of slow (though it does cache the results per store path locally).

So instead `hydra-queue-runner` could upload a small file describing the contents of the store path (`foo.narindex`) along with the NAR. Then `generate-programs-index` could download the `.narindex` files instead.
