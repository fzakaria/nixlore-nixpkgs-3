From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mautrix-*,meowlnir: fix updateScript
Date: Mon, 28 Dec 2026 21:45:38 +0000
Message-ID: <607095.c8165297575@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095#issuecomment-8165297575
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, you're right. I am not sure how I missed that when testing.

I think the issue is that we keep `tag` independent from `version`, which `nix-update` changes.

The two ways I can think of to fix this are:
- Tie `tag` to `version`, using something like
  ```nix
  tag =
    let
      parts = lib.splitString "." finalAttrs.version;
    in
    "v0.${builtins.elemAt parts 0}${builtins.elemAt parts 1}.${
      if builtins.length parts == 2 then "0" else builtins.elemAt parts 2
    }";
  ```

  This properly handles `version` formats `26.12` (v0.2612.0) and patches `26.12.1` (v0.2612.1).

- Have the updatescript update `tag` based on the release `tag_name`, using something like `update-source-version mautrix-whatsapp $TAG --version-key=tag` before invoking nix-update.

Which do you prefer? @Ma27
