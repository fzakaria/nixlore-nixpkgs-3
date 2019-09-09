From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xterm: Replace by nixos/xsession
Date: Mon, 09 Sep 2019 19:00:02 +0000
Message-ID: <68371.c529619703@nixpkgs.nixlore.dev>
In-Reply-To: <68371@nixpkgs.nixlore.dev>
References: <68371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68371#issuecomment-529619703
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writing user-friendly message is hard, with that said, let's think up better ones.

First of all, there are two situations where the message will be shown

 1. The user wants an xsession-based session, but has no `~/.xsession` file.
 1. The session selection somehow selected the xsession-based session in yet undetermined conditions. (Unlikely in the following NixOS releases where this will default to false.)

For the first kind of users, the message explains what to do correctly. Though, the phrasing ("the user") makes for a weirdly disjointed experience. "The user" is likely the one reading the message.

For the second kind of users, it does not help them. They are being asked to create a file they may not want, or know how to use. The message needs to *somehow* explain that they must choose another session in the display manager. Bonus points for detecting that there are other sessions enabled, when there aren't add that they need to enable other sessions. Additional bonus points to show specific instructions for the enabled display manager.
