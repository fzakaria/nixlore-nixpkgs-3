From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cachix: fails to build on master blocking nixpkgs-unstable
Date: Wed, 29 Apr 2020 08:07:46 +0000
Message-ID: <86263.c621053294@nixpkgs.nixlore.dev>
In-Reply-To: <86263@nixpkgs.nixlore.dev>
References: <86263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86263#issuecomment-621053294
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The servant error looks like a system-level problem. The build has succeeded, but for the part where the build result is copied back to the Hydra master (or the cache, or whatever). Maybe the LAN was down at that time? I think there's a good chance that the restarted build will succeed.
