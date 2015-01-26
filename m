From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fix for cross-compiling
Date: Mon, 26 Jan 2015 20:38:58 +0000
Message-ID: <5977.c71533514@nixpkgs.nixlore.dev>
In-Reply-To: <5977@nixpkgs.nixlore.dev>
References: <5977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5977#issuecomment-71533514
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine to do the conditional setting as is. They don't depend on each other (note that crossConfig is set by the derivation wrapper). If we did the set-and-override, _then_ there would be a dependency and assumption of order :)
