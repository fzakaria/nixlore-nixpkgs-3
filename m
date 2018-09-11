From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 18:48:14 +0000
Message-ID: <46524.c420380453@nixpkgs.nixlore.dev>
In-Reply-To: <46524@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#issuecomment-420380453
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofBorg failure is probably unrelated. It would be nice to still fix them in a separate commit though. They look like sandbox issues (`/usr/bin/env` is impure and not available in a sandbox) that should be fixable with a simple `patchShebangs` or `substituteInPlace`.
