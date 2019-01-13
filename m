From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel hasn't updated for 10+ days
Date: Sun, 13 Jan 2019 09:24:09 +0000
Message-ID: <53869.c453814442@nixpkgs.nixlore.dev>
In-Reply-To: <53869@nixpkgs.nixlore.dev>
References: <53869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53869#issuecomment-453814442
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bad test crept in which blocked evals for 5+ days, fixed by #53806.

The transient failures tends to block otherwise fine evals and makes it a lot harder to see what's wrong :frowning_face:.  AFAIK no one is quite sure what's causing them (though people suspect it's the `packet-epyc` machine getting overloaded). @samueldr increased the timeout yesterday, hopefully that will improve things https://github.com/NixOS/nixpkgs/pull/53828

The ova test failed after yesterdays staging-next merge, should be fixed by https://github.com/NixOS/nixpkgs/pull/53867 (getting staging-next to run nixos tests should improve these types of failures).
