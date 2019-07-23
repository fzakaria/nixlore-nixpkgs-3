From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: refactor to add Darwin support
Date: Tue, 23 Jul 2019 18:55:03 +0000
Message-ID: <64931.c514338269@nixpkgs.nixlore.dev>
In-Reply-To: <64931@nixpkgs.nixlore.dev>
References: <64931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64931#issuecomment-514338269
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace, I made the changes in response to @grahamc's complaints. They didn't like the `common // if darwin then darwin else linux)`, preferring inheriting the common attributes. (aside: I personally don't like the `inherit` mechanism because `with` can bring things in scope implicitly so you can't always tell where inheritted attributes are coming from.)

@grahamc also didn't like that all this derivation does is fetch the `.app` for darwin, preferring homebrew for this. But the linux derivation essentially does the same and I wrote this because I want to move *away* from brew. (Note there was some support for having this in nixpkgs despite "just fetching the `.app`.")
