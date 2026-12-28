From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bash: disable CoreFoundation in bundled gettext on darwin
Date: Mon, 28 Dec 2026 11:46:48 +0000
Message-ID: <565511.c8149187447@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511#issuecomment-8149187447
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228114648.vcFJejqbbA0dtl4yykvcYz8fq8_7Io_hEFWH1RPm_5o@z>

@booxter I'm sorry for the ping but could you please take a look at this?
Hydra have been randomly segfaulting darwin builds for some time and this seems related.

Some recent failures I noticed:



Package | Failed (UTC) | Hydra log
-- | -- | --
dolphin-emu-primehack | Dec 24, 15:18 | [358691838, step 1](https://hydra.nixos.org/build/358691838/step/1/log/raw)
gqrx-gr-audio | Dec 27, 14:21 | [358929603, step 1](https://hydra.nixos.org/build/358929603/step/1/log/raw)
powermanga | Dec 27, 14:21 | [358929965, step 2](https://hydra.nixos.org/build/358929965/step/2/log/raw)
qalculate-qt | Dec 26, 22:28 | [358920818, step 1](https://hydra.nixos.org/build/358920818/step/1/log/raw)
supersonic | Dec 28, 06:44 | [358945187, step 1](https://hydra.nixos.org/build/358945187/step/1/log/raw)
vicinae | Dec 26, 22:39 | [358921171, step 2](https://hydra.nixos.org/build/358921171/step/2/log/raw)
