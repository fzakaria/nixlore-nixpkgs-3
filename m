From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 29 Dec 2026 12:29:56 +0000
Message-ID: <603760.r6544275211@nixpkgs.nixlore.dev>
In-Reply-To: <603760@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#pullrequestreview-6544275211
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Design-wise, why are we keeping this API that lets you choose a path to put a secret at? If we want this to migrate to systemd-stub-style credentials eventually, we should do the same thing as `systemd-stub`: put them in either `/.extra/credentials/` or `/.extra/system_credentials/` and let the native systemd machinery handle it instead of a custom service. Then consumers should use `LoadCredential` / `LoadCredentialEncrypted` / `ImportCredential` to actually load them.

Similarly, I don't really see why we're making decisions about how to encrypt creds in the first place. Shouldn't the user be providing cred files directly, encrypted with whatever mechanism they want? It seems like we're only making this choice ourselves out of a need for compatibility with the old secrets API (i.e. so that we can still just ingest a plaintext file and do the encoding / encrypting automatically, rather than expecting a cred file), which is not a good reason.

Something to note: systemd-stub would only put creds in `/.extra/credentials` (or `/.extra/global_credentials`, but that's an irrelevant distinction for the purpose of this discussion), which is indicated to only support encrypted secrets. I have found a rather strange but useful behavior though, where such credentials get moved to `/run/credentials/@encrypted` regardless of whether they're actually encrypted, and will still work perfectly fine with `LoadCredential` when they are not encrypted. It's not clear to me if this is intentional behavior, but it does enable the use of unauthenticated credentials for consumers that have that need.
