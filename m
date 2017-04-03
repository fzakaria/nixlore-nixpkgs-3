From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace unrar with unarchiver
Date: Mon, 03 Apr 2017 07:52:09 +0000
Message-ID: <16868.c291072194@nixpkgs.nixlore.dev>
In-Reply-To: <16868@nixpkgs.nixlore.dev>
References: <16868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16868#issuecomment-291072194
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unrar is already marked as unfree package via `licenses.unfreeRedistributable` and only available when the allowUnfree option is set

so i think its not sensible to go for "killing" the unrar package, per se - in particular if its not yet a switchable runtime dependency for the other tools

any tool that adds rar support by expecting a unrar will need unrar until it is enhanced to also support unar

@vcunat i don't in particular understand why unrar has to go from the small build set just because a different package that is NOT a replacement is added
