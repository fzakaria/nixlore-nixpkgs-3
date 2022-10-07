From: "dunnl" <dunnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack URL handler
Date: Fri, 07 Oct 2022 18:49:38 +0000
Message-ID: <18791.c1271967593@nixpkgs.nixlore.dev>
In-Reply-To: <18791@nixpkgs.nixlore.dev>
References: <18791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18791#issuecomment-1271967593
X-GitHub-Login: dunnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still having issues with Slack and its URLs. I'm on Nixos 22.05
```
>nixos-version
22.05.2568.9b9f4bb4e11 (Quokka)
```
and Slack installed with `nix-env -iA nixos.slack` doesn't reliably handle magic links. I'm trying to open `slack://` URLs from Chrome, which is calling `xdg-open`. Running `slack` from a shell shows that Slack is in fact getting the message. I see
```
[10/07/22, 14:32:18:847] info: Store: HANDLE_DEEP_LINK {
  "url": "slack://t01165hkflk/magic-login/<my magic login hash>"
} 
```
However, nothing is happening in Slack's GUI. This behavior does not change when I install Slack system-wide. My DE is Plasma if that makes any difference. (Hard for me to tell with this sort of thing.)
