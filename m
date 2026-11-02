From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: bake T3 Connect public identifiers into the web client
Date: Mon, 02 Nov 2026 17:49:05 +0000
Message-ID: <555921.c6584180622@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921#issuecomment-6584180622
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102174905.FylbICVf8w6gl-nVb_ubdBt_XZMAZDtaSdznqGOTVcU@z>

We use the same approach in [OSSystems/t3code-nix](https://github.com/OSSystems/t3code-nix/commit/820814a8dcd0e3ad8ea54ac7fa9646f59c031fe6): copy upstream’s `.env.example` to `.env` before building, and set `T3CODE_DESKTOP_LAUNCHER_PATH` to the packaged desktop launcher. We carry these packaging fixes to keep T3 Connect available in our v0.1.6 package.

I reviewed the current diff against our packaging. The build-time configuration and launcher override match what we carry. This PR also supplies the desktop URL-handler MIME type and runtime tools. Merging it would let us drop the corresponding local overrides when we update our nixpkgs input.

Our package separately sets `T3CODE_CLOUDFLARED_PATH` to nixpkgs’ `cloudflared`, so the relay client is Nix-managed. That is independent of this PR.

This is a source/packaging review; I have not built this PR head or independently tested its SSO flow.

Assisted by Codex (gpt-6.1-sol).
