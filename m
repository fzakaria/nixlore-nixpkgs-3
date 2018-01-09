From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (all?) rust projects need hashes updated, broken by recent change
Date: Tue, 09 Jan 2018 12:35:24 +0000
Message-ID: <33647.c356271975@nixpkgs.nixlore.dev>
In-Reply-To: <33647@nixpkgs.nixlore.dev>
References: <33647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33647#issuecomment-356271975
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on what you're doing you'll either get an error about wrong cargo hash or an error like:

```
ERROR: file not found: /nix/store/0glffj6hyfaqq9qd44xgfbjnrsa4f46p-ion-1.0.5-vendor/.config
try updating the cargoSha256
```

(Which you can confirm is a hash problem by building `project.cargoDeps --check` instead of `project`)
