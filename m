From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: respect user-chosen output even with extraOutputsToInstall
Date: Tue, 31 May 2016 01:16:38 +0000
Message-ID: <15816.c222572759@nixpkgs.nixlore.dev>
In-Reply-To: <15816@nixpkgs.nixlore.dev>
References: <15816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15816#issuecomment-222572759
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more thinking, it does seem to me that not respecting `extraOutputsToInstall` when an output is chosen is more logical, because one can guess that without knowing our "outputs are recursively available in outputs" thing. That is, one might more likely expect that when he specifies `foo.lib`, `foo.bin` won't be used because it's not exposed at all.

However, I feel too biased to make any conclusions, and also completely skip the question of convenience (current way may make some patterns easier) and cost of changing vs benefits (it seems we don't use that corner case much, but I cannot testify). So I'm unsure how to proceed with this...

EDIT: ...and this might very fast roll down to a bikeshedding festival.
