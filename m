From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Thu, 14 Mar 2019 18:20:16 +0000
Message-ID: <57519.c472998941@nixpkgs.nixlore.dev>
In-Reply-To: <57519@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#issuecomment-472998941
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: Rebased with a few fixups and added the things you mentioned, except the one about adding the full unit closure to the chroot. When looking at how I used this in the past, I frequently use `EnvironmentFile`/`environment` to pass secrets to the service. I wouldn't want those to ever be available to the service in question and as mentioned, there is still the `packages` option to provide extra paths to add to the closure.

I could however add an option which allows to include the full unit closure, but I'm very reluctant to make it the default.
