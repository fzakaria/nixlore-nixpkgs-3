From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GCE updates to ntp server and to fetch all ssh keys
Date: Fri, 29 May 2015 22:34:20 +0000
Message-ID: <5515.c106951785@nixpkgs.nixlore.dev>
In-Reply-To: <5515@nixpkgs.nixlore.dev>
References: <5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5515#issuecomment-106951785
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stephen Weinberg suggest that we check the instance id upon boot, and if it ever changes, then delete the ssh host keys.  Then we could follow your suggestion of only downloading host keys from the metadata server if they ssh host keys are missing (and if that fails the ssh service will generate new random host keys).

I'm not sure how I feel about the idea.
