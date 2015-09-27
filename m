From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Sun, 27 Sep 2015 21:06:57 +0000
Message-ID: <10100.c143595120@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-143595120
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"devicemapper" seems to work fine on my machine. Is it just NixOS VM tests that crashes?

I see a couple of ways forward:
1. remove the virtualisation.docker.storageDriver option, but add --storage-driver= to extraOptions (just to fix VM tests)
2. keep virtualisation.docker.storageDriver, set default to "overlay" (which fixes the VM test) and remove the custom VM test setting.

Thoughts?
