From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnidiff: init at 0.8.0
Date: Wed, 04 Nov 2026 06:08:13 +0000
Message-ID: <581923.rc4464227037@nixpkgs.nixlore.dev>
In-Reply-To: <581923.patch.f005e0e7dd3a@nixpkgs.nixlore.dev>
References: <581923@nixpkgs.nixlore.dev> <581923.patch.f005e0e7dd3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581923#discussion_r4464227037
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104060813.0XkxqoikgUYwC6Oez_3LLXsNkNllLitSpuTLwzPOWLE@z>

> diff --git a/pkgs/by-name/om/omnidiff/package.nix b/pkgs/by-name/om/omnidiff/package.nix

```suggestion
    changelog = "https://github.com/ivankovic/omnidiff/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```

Else it would eval to smth like https://github.com/ivankovic/omnidiff/blob/refs/tags/v0.36.2/CHANGELOG.md which isn't a valid GitHub link.

`rev` defaults too `"refs/tags/${tag}"`
