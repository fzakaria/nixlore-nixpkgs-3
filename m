From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: builder doesn't stop if there are missing extra libraries
Date: Sat, 08 Nov 2014 16:31:04 +0000
Message-ID: <3532.c62263889@nixpkgs.nixlore.dev>
In-Reply-To: <3532@nixpkgs.nixlore.dev>
References: <3532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3532#issuecomment-62263889
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `./Setup configure` is run as part of a pipe, so the error code is lost. This can be fixed by adding `set -o pipefail` to the generic builder. Incidentally, this has been done in 66d89ef2a4ff8b9a525985de3ae197dface0d8a5 already, so once the `staging` branch is merged into `master`, this issue will be resolved.
