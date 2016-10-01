From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus does not work with any toolkit
Date: Sat, 01 Oct 2016 19:16:58 +0000
Message-ID: <19134.c250931441@nixpkgs.nixlore.dev>
In-Reply-To: <19134@nixpkgs.nixlore.dev>
References: <19134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19134#issuecomment-250931441
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deleting `$HOME/.cache/ibus-table` fixed the problem, even though there didn't seem to be anything actually cached there! It was just logs... Should we update the ibus-daemon wrapper to delete that cache at startup? It doesn't hold any configuration data. Actually, it doesn't seem to hold anything at all.
