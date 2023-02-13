From: "basile-henry" <basile-henry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack URL handler
Date: Mon, 13 Feb 2023 10:10:44 +0000
Message-ID: <18791.c1427669571@nixpkgs.nixlore.dev>
In-Reply-To: <18791@nixpkgs.nixlore.dev>
References: <18791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18791#issuecomment-1427669571
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, slack sees the magic link from `xdg-open` (both manually run and from chrome) but doesn't seem to do anything with it:
```
[02/13/23, 11:04:52:998] info: Store: HANDLE_DEEP_LINK {
  "url": "slack://<some-hash>/magic-login/<my magic link login hash>"
}
```
I have tried to update all my nix-channels and upgrade everything. I have tried to use slack both from nixpkgs 22.11 and unstable. I usually have slack installed via home-manager but I also tried installing it at the NixOS system level.

Here is the most recent version (unstable) I tried (that still didn't work):
```bash
❯ slack --version
4.29.149

❯ nixos-version
22.11.2523.1b82144edfc (Raccoon)
```
