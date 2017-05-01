From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 15:31:12 +0000
Message-ID: <25304.c298355246@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298355246
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra my sense is that the reason you'd add stuff to meta rather than a comment is that you want it to be structured for some form of machine consumption. If you want a machine to consume it, you generally want it to have a reasonably well defined schema. So it doesn't seem too burdensome to ask people wanting to add a new meta attribute to add it to the central schema first (and it'll be easy for them to tell if they miss it because it'll fail eagerly now)

On the evaluation speed, I don't know and haven't measured yet. Where can I find evaluation times in Hydra? I guess if it slows it down excessively we can turn it off, but given the literally dozens of edits I made to `nixpkgs` here to fix stupid typos I found with this feature, this is solving a real problem, so I'm loath to privilege speed of Hydra evaluation (which is rare and not something user-facing, and comparatively small compared to build time) over the system silently ignoring typo'd meta tags.
