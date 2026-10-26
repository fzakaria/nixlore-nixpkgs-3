From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Mon, 26 Oct 2026 08:43:03 +0000
Message-ID: <576743.c6411837503@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#issuecomment-6411837503
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026084303.4JenD0zKMea0e1rF6nsLbi0Z6qyojrCc45z9iMa81BQ@z>

`mitos-unwrapped:` versionCheckHook fails on `aarch-darwin` since `ms --version` wants to load its config folder... Maybe we should report this to upstream?

- https://github.com/mitos-editor/mitos/issues/799

`mitos:` On macOS, `TreeSitterGDScript/` and `TreeSitterGdscript/` count as the same folder, so they merge into one when unpacked, while Linux keeps two separate folders. The unpacked tree then differs between the two systems, so the hash differs. This seems to be a leftover from renaming. This could also be reported I think.

- https://github.com/PrestonKnopp/tree-sitter-gdscript/issues/103
- https://gitlab.com/cryptomilk/tree-sitter-rpmspec/-/work_items/33

I dont think that we will get the fixes anytime soon. I have implemented a workaround. If anything changes I will remove it.
