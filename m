From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Thu, 26 Nov 2015 14:25:20 +0000
Message-ID: <11279.c159926947@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-159926947
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @shlevy @domenkozar Do we want do have this kind of functionality in `nixos-rebuild`, or is it better suited for a separate tool?

Pros: Makes it very convenient to deploy NixOS machines that you for some reason don't want to manage with nixops or similar. Also, this is not a large commit at all. If you were to do this in a separate tool you would have to copy most of the stuff from `nixos-rebuild` to that tool anyway.

If we think this is a good idea, some feedback on the ui/semantics/implementation is welcome. Documentation will be written when that is settled.

@proger This basically replicates the remote build functionality from [upcast](https://github.com/zalora/upcast), but in a more NixOS-centric fashion. Do you have any input on the user interface described in the commit message?
