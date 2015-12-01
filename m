From: "anicole" <anicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KeePass: add plugin support; include keefox
Date: Tue, 01 Dec 2015 18:07:30 +0000
Message-ID: <11206.c161050238@nixpkgs.nixlore.dev>
In-Reply-To: <11206@nixpkgs.nixlore.dev>
References: <11206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11206#issuecomment-161050238
X-GitHub-Login: anicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas Do you mean, why did I split keepass and keepass-with-plugins? No technical reasons. I thought it may be preferred to keep existing package separate for clarity and for people who'd prefer not to patch source. I may merge them, if it is preferred.

About moving patch to a file: yes, It'd be nicer. I've tried moving header, line and footer parts into files, read them in, do substitution in string from the line part, and concatenate all parts together. Loading string from files caused nix to raise error about hashing derivation (AFAIU - I did not understand fully). I will try again then. :)
