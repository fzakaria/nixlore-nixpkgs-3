From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-managed mutable state?
Date: Thu, 16 Apr 2015 21:54:21 +0000
Message-ID: <7420.c93848348@nixpkgs.nixlore.dev>
In-Reply-To: <7420@nixpkgs.nixlore.dev>
References: <7420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7420#issuecomment-93848348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the location: just specify a unique tag (string) for the instance, so two evaluations get the same directory iff the specify the same tag (concatenated with the name of service, for example). You don't really need to hash the tag(+service) string, as it probably won't be too long anyway.

The rest seems just about coding what to do if that path is in some particular state (and needs to be created/upgraded/etc). Note: I only thought about all this for five minutes or so.
