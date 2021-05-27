From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: add test and additional config options [WIP]
Date: Thu, 27 May 2021 07:23:10 +0000
Message-ID: <68884.c849400776@nixpkgs.nixlore.dev>
In-Reply-To: <68884@nixpkgs.nixlore.dev>
References: <68884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68884#issuecomment-849400776
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


`dataDir` itself isn't necessarily needed. We have it for stuff like databases where you very likely want control over
where it's stored, but for services without special requirements, we just stick it under /var/lib/foo and ideally run it
with DynamicUser = true;

That doesn't change the fact, that we need proper migration or at the very least guard it behind `stateVersion`.
