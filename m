From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Mon, 09 Jul 2018 19:57:16 +0000
Message-ID: <43127.c403600931@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-403600931
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Thanks for the ping and effort re:musl!

* Pinging is great! Hopefully there's a "musl team" to ping soon, see #43265
* Cross-compilation is often more problematic than native building--so if you're on a x86_64-linux builder you can test musl support by simply prepending "pkgsMusl" to the attribute.  So, `pkgsMusl.polkit` :).  That said you'll still encounter dependency problems while I cleanup the systemd patchery (long been working in my fork for the curious, but that's mostly a staging area for things I'm sending uptsream :))
* If in doubt or no response, dropping the patch is the right thing and no worries (indeed, apologies for the trouble).  But if you know you're dropping things or MIGHT be breaking things, please ping me/us anyway (as you've done) so we aren't surprised later :).  Much appreciated.

I haven't investigated the musl patch situation yet since it appears to have build problems elsewhere that need attention. (And I'm hoping to clean up systemd bits for inclusion soon!)
