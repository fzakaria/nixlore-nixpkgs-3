From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Wed, 16 Aug 2017 12:19:50 +0000
Message-ID: <28057.c322752772@nixpkgs.nixlore.dev>
In-Reply-To: <28057@nixpkgs.nixlore.dev>
References: <28057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057#issuecomment-322752772
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't see how this can be done without being unbearably ugly.

Besides, I don't see how set -u is really a good match for stdenv code since a huge number of the variables are optional / valid to have unset... leading to this sprinkling of `${:-}` everywhere and the potential minefield of forgetting to use it where necessary.
