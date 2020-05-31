From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sun, 31 May 2020 22:00:39 +0000
Message-ID: <76542.c636536651@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-636536651
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'd personally prefer `null` over `".local"` / `".localdomain"`, as it is something the user notices during config evaluation vs. "suddenly a weird fqdn appearing in various places".

Looking further to nixpkgs, and how `networking.domain` is used in some places, we might want to update some of the logic there (see the matomo and dokuwiki modules, for example)
