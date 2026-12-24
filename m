From: "steinerl" <steinerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/jellyfin: fix missing EncoderPreset in encoding.xml
Date: Thu, 24 Dec 2026 20:56:12 +0000
Message-ID: <607041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607041
X-GitHub-Login: steinerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `services.jellyfin.transcoding.encodingPreset` option is silently ignored because it is not written to the generated `encoding.xml`.

This PR adds the missing XML element and extends the existing NixOS test to verify the configured preset via the Jellyfin API.

The corresponding property in Jellyfin is called [`EncoderPreset`](https://github.com/jellyfin/jellyfin/blob/v12.4/MediaBrowser.Model/Configuration/EncodingOptions.cs#L218-L221) and defaults to [`auto`](https://github.com/jellyfin/jellyfin/blob/v12.4/MediaBrowser.Model/Configuration/EncodingOptions.cs#L46). The available presets are defined in the [`EncoderPreset` enum](https://github.com/jellyfin/jellyfin/blob/v12.4/MediaBrowser.Model/Entities/EncoderPreset.cs).

Assisted-by: OpenAI Codex (GPT-6.3-Astra)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607041
base-commit: 880462ca396e64fa0c74c0e9db954a594889aa4d
