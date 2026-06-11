From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Thu, 11 Jun 2026 18:45:38 +0000
Message-ID: <511134.c4683856507@nixpkgs.nixlore.dev>
In-Reply-To: <511134@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#issuecomment-4683856507
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260611184538.TkuLj606UN2JlqE2POfFmDw0D3yr57fijB1XWigUYTo@z>

Per the suggestion I put the dependencies in a separate `deps.nix` file and imported it instead of putting them in `srcs`. `src` is now only Lute's source. The dependencies also no longer need to be writable because BoringSSL is no longer vendored, so I decided to use `linkFarm` to fetch the dependencies similar to what the Zig ecosystem is doing.

Sorry for the changes churn 😅
