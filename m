From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: Ask for admin privileges
Date: Thu, 09 Feb 2023 15:49:28 +0000
Message-ID: <55802.c1424412000@nixpkgs.nixlore.dev>
In-Reply-To: <55802@nixpkgs.nixlore.dev>
References: <55802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55802#issuecomment-1424412000
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there is [a conscious decision to not automatically run sudo](https://github.com/NixOS/nixpkgs/pull/57333#issuecomment-493048194), but make it explicit.

It is possible to run sudo automatically when using `--use-remote-sudo`:

```
$ nixos-rebuild --use-remote-sudo boot
```

Should the user be informed about this option when they run into permission errors?
