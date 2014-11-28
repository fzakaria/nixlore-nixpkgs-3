From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add systemd system sleep hook dir
Date: Fri, 28 Nov 2014 06:48:39 +0000
Message-ID: <5162.c64860569@nixpkgs.nixlore.dev>
In-Reply-To: <5162@nixpkgs.nixlore.dev>
References: <5162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5162#issuecomment-64860569
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The man page has been updated since I last looked at it. Contains this telling line:
"Note that scripts or binaries dropped in /usr/lib/systemd/system-sleep/ are intended for local use only and should be considered hacks."
Fair enough. Support the hacks or not? If the consensus is not to support the hacks then I'd go for:
1. remove systemd-sleep man page. Thus the user is not told a feature exists that doesn't
2. keep the interface but change to one-shot tasks like you describe.
