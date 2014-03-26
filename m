From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Wed, 26 Mar 2014 21:58:56 +0000
Message-ID: <2020.c38745581@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38745581
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- If the only concern is what is legal for Hydra to distribute, we should enable the Infinality patches, but disable them in fontconfig at runtime by default. AFAIK, EU countries don't recognize software patents, and if we don't care about legality for the downloading user, so be it. Enabling Infinality  should be a completely runtime issue, if we don't care about patents.
- I don't think it's fair to compare the risk of infringing unspecified patents on unspecified software, to the risk of infringing patents the upstream author acknowledges encumber his software.

Footnote: Right now, by default, the environment settings for Infinality aren't made, so the patches are mostly disabled, but Infinality's fontconfig settings are left enabled. This is probably the cause of most font rendering glitches on NixOS. As I alluded to before, I'm working on a patch to make it possible to truly disable Infinality's fontconfig settings at runtime.
