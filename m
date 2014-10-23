From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME3 sound settings are not persistent
Date: Thu, 23 Oct 2014 11:50:59 +0000
Message-ID: <2918.c60227658@nixpkgs.nixlore.dev>
In-Reply-To: <2918@nixpkgs.nixlore.dev>
References: <2918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2918#issuecomment-60227658
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually looks like an upstream issue:
- There are no messages in the journal about gsettings using the memory backend
- Volume levels are preserved across reboots for both (all) audio outputs.
- Only the choice of audio output device is lost across reboots.

I guess gnome developers simply don't try to persist the audio output device :-/
