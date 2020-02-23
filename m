From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Sun, 23 Feb 2020 22:12:37 +0000
Message-ID: <80907.c590122482@nixpkgs.nixlore.dev>
In-Reply-To: <80907@nixpkgs.nixlore.dev>
References: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907#issuecomment-590122482
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bhipple I'm aware it's a weird "solution", to a problem you don't have.

This is not supposed to help people familiar with what stateVersion does, but those who skip or misinterpret the comment above stateVersion, and end up feeling like they need to change it. And that does happen, more often than you might think. This PR was prompted by another person running into hard-to-diagnose issues that occur when you *don't* know what stateVersion does.

Either way, something needs to improve about error handling of `stateVersion = "nixos-unstable";`.

Being able to read changelogs is a good point, I hadn't considered that before.
Do you think it would be sufficient to add a comment about the initially installed version above?
