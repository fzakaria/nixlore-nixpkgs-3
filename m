From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Sun, 17 Feb 2019 01:07:50 +0000
Message-ID: <53143.r204540946@nixpkgs.nixlore.dev>
In-Reply-To: <53143@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143#pullrequestreview-204540946
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@liff This looks good, thanks! Just one point: here, it looks like a MitM to someone who runs the update script can execute arbitrary code on the computer running the update script (via the `$versions` substitution), so it's I think a bit too permissive.

Maybe it'd be possible to write it in a more defensive way, to prevent that from happening?
