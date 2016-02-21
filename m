From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make local udev rules higher prioritized
Date: Sun, 21 Feb 2016 22:44:57 +0000
Message-ID: <13059.c186936653@nixpkgs.nixlore.dev>
In-Reply-To: <13059@nixpkgs.nixlore.dev>
References: <13059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13059#issuecomment-186936653
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, indeed -- removing `extraRules` completely might be too harsh now. I've updated the patch.

I think this is good to go and should remove much of the confusion around udev rules not working, but I want @edolstra comment as someone who's more knowledgeable on udev. What do you think? tl;dr: this splits out `extraRules` option into two separate ones for pre- and post-rules -- I expect that people who know what they are doing would now have a place to write post-rules and people who just want some god-damned rule found for their device to work would try both options and get it working one way or another.
