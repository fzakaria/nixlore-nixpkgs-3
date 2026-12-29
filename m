From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/victorialogs: switch from systemd-journal-upload to alloy
Date: Tue, 29 Dec 2026 17:04:09 +0000
Message-ID: <608920.c8193267210@nixpkgs.nixlore.dev>
In-Reply-To: <608920@nixpkgs.nixlore.dev>
References: <608920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608920#issuecomment-8193267210
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In NixOS, systemd is the standard. Given that, I don’t understand why you would want to move away from the systemd toolchain—especially here, of all places. It’s not as if you’re making it optional—which I could totally understand—but rather, you are explicitly replacing systemd-journal with Alloy. What do you gain by doing that?

I've wanted to replace systemd-journal-upload for a while in the test since very few people actually use it in production.
Most I people I talked to (and me personally) use Alloy for uploading the journal to Loki/VL.
Now that the systemd team wants to deprecate it, I finally came around to replacing it.
