From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize input method management
Date: Sun, 29 Nov 2015 10:53:19 +0000
Message-ID: <11138.c160400218@nixpkgs.nixlore.dev>
In-Reply-To: <11138@nixpkgs.nixlore.dev>
References: <11138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11138#issuecomment-160400218
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The contributor manual is a little vague regarding this topic, so I would love to have more inputs of people aware of dos and donts on the package file hierarchy.

Probably don't put much effort into the hierarchy. My feeling after NixCon is that there is a general agreement that the file hierarchy is confusing, and it's likely we will (1) flatten it significantly (so that you don't need to guess where a package might be located) and (2) make it closer to the attribute hierarchy. The problem with this is that doing such a thing would make a terrible mess with any merges and cherry-picks between versions before and after the renames.
