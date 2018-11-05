From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Description of localSystem is not helpful
Date: Mon, 05 Nov 2018 11:13:34 +0000
Message-ID: <49510.c435838740@nixpkgs.nixlore.dev>
In-Reply-To: <49510@nixpkgs.nixlore.dev>
References: <49510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49510#issuecomment-435838740
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that NixOS would be better off with a 'host' and 'target' option. Conceptually:
 - host: where it's built
 - target: the system type that the NixOS instance will be compiled for

This should probably have been represented as
 - `nixpkgs.system`: target
 - `nixpkgs.hostSystem`: host

They should both default to the current system.

Is it too late for this?
