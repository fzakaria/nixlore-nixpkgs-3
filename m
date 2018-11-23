From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 11.4.4 -> 11.5.0
Date: Fri, 23 Nov 2018 18:49:52 +0000
Message-ID: <50962.c441302728@nixpkgs.nixlore.dev>
In-Reply-To: <50962@nixpkgs.nixlore.dev>
References: <50962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50962#issuecomment-441302728
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this was caused by a missing `services.nginx.recommendedProxySettings` setting in my test setup.

As redirecting to localhost isn't desirable anyhow, I updated the nixos test to set this, and compare the redirect to not redirect to localhost.
