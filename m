From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Tue, 22 Oct 2024 10:08:05 +0000
Message-ID: <84105.c2428860719@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-2428860719
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running into these issues as well. I think the direction these days is to *not set any console-related kernel cmdline options*,  so the device tree defaults can take over.

I can send a PR for this, but we need to test it doesn't break console on some common boards that might be missing it.
