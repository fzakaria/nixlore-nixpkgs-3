From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: fails to start with xauth error
Date: Wed, 07 Oct 2015 03:57:56 +0000
Message-ID: <10211.c146071769@nixpkgs.nixlore.dev>
In-Reply-To: <10211@nixpkgs.nixlore.dev>
References: <10211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10211#issuecomment-146071769
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed _properly_ in 6a80bb9. The config file was not loaded because it was "too old." It wasn't actually, but its mtime was being compared against an uninitialized value.
