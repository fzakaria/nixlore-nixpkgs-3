From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/etc: sanitize /etc setup script
Date: Thu, 31 May 2018 10:40:03 +0000
Message-ID: <41276.c393490236@nixpkgs.nixlore.dev>
In-Reply-To: <41276@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276#issuecomment-393490236
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While fixing the sanitization of $sources, I realised that I'd missed the globbing section of the script. On looking into it, the globbing section is a) inherently unsanitised, and b) impossible to reach, as it requires a nix store path to have a `*` in it. I've gone through the history, and it seems to come from a time when the `source` property was not typed (i.e. could be a string). I therefore think it is safe to remove.
