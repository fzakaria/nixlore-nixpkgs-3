From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.1.6 -> 12.3.5, bundler: 1.17.2 -> 1.17.3
Date: Tue, 08 Oct 2019 14:50:01 +0000
Message-ID: <70216.c539550338@nixpkgs.nixlore.dev>
In-Reply-To: <70216@nixpkgs.nixlore.dev>
References: <70216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70216#issuecomment-539550338
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed some changes - two major ones:
- Rewrote the base package and updater to only use the `gitlab-org/gitlab` repo and simply delete the `ee` directory for the community edition
- Build the frontend assets instead of extracting them from the debian build - this means we don't have to rely on upstream builds, which sometimes take quite a while to finish. As an added bonus it also saves more than 500MB on downloads, but at the expense of added build time.

... and two smaller ones:
- Updated to 12.3.5
- Added myself to list of maintainers for gitlab, gitlab-shell and gitlab-workhorse. I don't mind removing this if anyone is opposed. :)
