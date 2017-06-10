From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Sat, 10 Jun 2017 17:06:07 +0000
Message-ID: <20271.c307577876@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#issuecomment-307577876
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope that most NixOS user _would never have to learn_ about `mkIf`, `mkOverride`, or `mkOrder`.

Thus, I am highly worried about the order of the window / desktop managers, as this is an option which is quite visible to new desktop users of NixOS.  While I do not expect new users to split their modules them-self, I would still expect to have new users import someone else configuration.

Before, importing someone configuration would raise an error message about the fact that the option is defined twice.  In this new case this would pick one at random.

I think it would be better to have each window / desktop manager define what is their default display manager with `mkDefault`, and raise an error if we do not have a uniquely preferred display manager as the result of the merge.  Thus, a user having selected both KDE and Gnome would be prompted to select a display manager as there is no guessable default.

What do you think?
